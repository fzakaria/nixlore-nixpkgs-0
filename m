From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mise: 2026.8.6 -> 2026.9.18
Date: Wed, 30 Sep 2026 06:25:52 +0000
Message-ID: <565961.c5905440732@nixpkgs.nixlore.dev>
In-Reply-To: <565961@nixpkgs.nixlore.dev>
References: <565961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565961#issuecomment-5905440732
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @betaboon Thanks for the thorough update. I ran `nix-build -A mise` on x86_64-linux: 4,636 tests passed, but two failed because their skip patterns are missing the new `links` module:
> 
> ```nix
> "file::tests::links::un_dmg_accepts_license_and_extracts_app"
> "file::tests::links::un_dmg_extracts_app_without_license"
> ```
> 
> Also, statix notes that the parentheses can be dropped from:
> 
> ```nix
> lib.optionals (stdenv.hostPlatform.isDarwin)
> ```

thank you for testing, i didnt have access to a linux machine for a couple of days.

i just pushed both those changes.
