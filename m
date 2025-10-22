From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] servo: 0-unstable-2025-07-30 -> 0.0.1-unstable-2025-10-20
Date: Wed, 22 Oct 2025 13:40:52 +0000
Message-ID: <453957.rc2452146412@nixpkgs.nixlore.dev>
In-Reply-To: <453957.rc2451869939@nixpkgs.nixlore.dev>
References: <453957@nixpkgs.nixlore.dev> <453957.rc2451869939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453957#discussion_r2452146412
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
> @@ -159,7 +173,6 @@ rustPlatform.buildRustPackage {
>    };

Too early, IMO. As mentioned earlier the first release didn't support the latest 1.89.0 while 1.90.0 was already released.
