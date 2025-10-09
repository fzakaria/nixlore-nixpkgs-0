From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.fetchCargoVendor: try all manifests until one succeeds, zed-editor: 0.204.5 -> 0.206.7
Date: Thu, 09 Oct 2025 20:51:10 +0000
Message-ID: <449845.c3387451986@nixpkgs.nixlore.dev>
In-Reply-To: <449845@nixpkgs.nixlore.dev>
References: <449845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449845#issuecomment-3387451986
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should be able to delete the directory in question in the `postBuild` of staging.
You probably have to use some globs, because you can't know what the git hash is.
