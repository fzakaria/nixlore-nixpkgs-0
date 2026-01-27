From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraria-server: 1.4.4.9 -> 1.4.5.0
Date: Tue, 27 Jan 2026 18:09:08 +0000
Message-ID: <484458.c3806713376@nixpkgs.nixlore.dev>
In-Reply-To: <484458@nixpkgs.nixlore.dev>
References: <484458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484458#issuecomment-3806713376
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just changing the version number does not work. You need to regenerate the hashes. (set the hash to an empty string and try to build the package)
