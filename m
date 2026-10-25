From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccal: drop
Date: Sun, 25 Oct 2026 21:02:44 +0000
Message-ID: <578950.r5645290256@nixpkgs.nixlore.dev>
In-Reply-To: <578950@nixpkgs.nixlore.dev>
References: <578950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578950#pullrequestreview-5645290256
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One small change. Please add an throw to `pkgs/top-level/aliases.nix`

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#deprecatingremoving-packages

That way users of the package are better informed why something disappeared.
