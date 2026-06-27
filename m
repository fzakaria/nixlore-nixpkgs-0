From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] glibc: read a per-DSO resolution-cache note (stat-storm #481620)
Date: Sat, 27 Jun 2026 22:45:54 +0000
Message-ID: <535735.rc3486930124@nixpkgs.nixlore.dev>
In-Reply-To: <535735.rc3486445835@nixpkgs.nixlore.dev>
References: <535735@nixpkgs.nixlore.dev> <535735.rc3486445835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535735#discussion_r3486930124
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/glibc-resolution-cache/default.nix b/pkgs/test/glibc-resolution-cache/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +    touch "$out"
> +  '';
> +
> +  meta = {
> +    description = "End-to-end test of the glibc DT_NEEDED resolution cache note";
> +    maintainers = with lib.maintainers; [ domenkozar ];
> +    # ld-linux-x86-64.so.2 path and the layout assumptions are x86_64-specific.
> +    platforms = [ "x86_64-linux" ];

I've made it work for other platforms.
