From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotifast: 0.14.2 -> 0.17.1
Date: Tue, 03 Nov 2026 21:53:00 +0000
Message-ID: <581691.rc4460884837@nixpkgs.nixlore.dev>
In-Reply-To: <581691.rc4459864377@nixpkgs.nixlore.dev>
References: <581691@nixpkgs.nixlore.dev> <581691.rc4459864377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581691#discussion_r4460884837
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotifast/package.nix b/pkgs/by-name/sp/spotifast/package.nix

Both of the dependencies are used by soloist https://github.com/crmne/spotifast/blob/d3ad3a61424ff220a39135c0d36bd204bde3cf4c/src/soloist/mod.rs#L415

For reference the soloist nix package includes them as well https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/so/soloist/package.nix#L63
