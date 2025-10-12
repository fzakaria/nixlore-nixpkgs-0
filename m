From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pingus: unstable-0.7.6.0.20191104 -> 0.7.6-unstable-2025-07-21
Date: Sun, 12 Oct 2025 08:22:21 +0000
Message-ID: <451098.rc2423402031@nixpkgs.nixlore.dev>
In-Reply-To: <451098.patch.28de29eff9f6@nixpkgs.nixlore.dev>
References: <451098@nixpkgs.nixlore.dev> <451098.patch.28de29eff9f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451098#discussion_r2423402031
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/strutcpp/package.nix b/pkgs/by-name/st/strutcpp/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  doCheck = true;
> +
> +  meta = {
> +    description = "Collection of string utilities";
> +    maintainers = [ lib.maintainers.SchweGELBin ];
> +    platforms = lib.platforms.linux;
> +    license = lib.licenses.free;

Remark: The `strutcpp` licenses [seems to be `lgpl3Plus`](https://github.com/Grumbel/strutcpp/commit/d677a0433ec5c22b0a6d8037aaf9795d5e1a233f), this is not 100% clear to me, however, and `free` is certainly also correct.
