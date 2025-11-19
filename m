From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devpod-desktop: fix build
Date: Wed, 19 Nov 2025 22:44:40 +0000
Message-ID: <463263.c3554924062@nixpkgs.nixlore.dev>
In-Reply-To: <463263@nixpkgs.nixlore.dev>
References: <463263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463263#issuecomment-3554924062
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC you may use ` cargoPatches = [ ./something.patch ]; ` to make a patch work with the cargo deps fetcher instead of doing  postUnpack schenanigans.
