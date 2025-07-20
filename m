From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuatara: init at 1631040452-unstable-2025-04-29
Date: Sun, 20 Jul 2025 13:53:15 +0000
Message-ID: <426920.rc2217817371@nixpkgs.nixlore.dev>
In-Reply-To: <426920.patch.aee83dd48915@nixpkgs.nixlore.dev>
References: <426920@nixpkgs.nixlore.dev> <426920.patch.aee83dd48915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426920#discussion_r2217817371
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuatara/package.nix b/pkgs/by-name/tu/tuatara/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  meta = {
> +    description = "Ziggidy *nix system info fetcher. WIP";
> +    homepage = "https://github.com/q60/tuatara";
> +    license = lib.licenses.unlicense;
> +    maintainers = with lib.maintainers; [ yiyu ];
> +    mainProgram = "tuatara";
> +    inherit (zig_0_13.meta) platforms;

The program is not interpreted by Zig, it's compiled, so its platform availability doesn't always match that of Zig itself
