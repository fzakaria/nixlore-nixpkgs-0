From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] servo: 0-unstable-2025-07-30 -> 0.0.1-unstable-2025-10-20
Date: Wed, 22 Oct 2025 13:56:38 +0000
Message-ID: <453957.rc2452197775@nixpkgs.nixlore.dev>
In-Reply-To: <453957.rc2451869939@nixpkgs.nixlore.dev>
References: <453957@nixpkgs.nixlore.dev> <453957.rc2451869939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453957#discussion_r2452197775
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
> @@ -159,7 +173,6 @@ rustPlatform.buildRustPackage {
>    };

Yes, but currently the update script will bump the version to `0-unstable-*`, so we should either modify `update.sh` to account for the new tag (`0.0.1`) or we can use the update script above, which will bump the version to `0.0.1-unstable-*`.
