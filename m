From: "ScottCowe" <ScottCowe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] itm-decode: init at 0.8.0
Date: Fri, 06 Feb 2026 16:06:35 +0000
Message-ID: <487611.rc2774874530@nixpkgs.nixlore.dev>
In-Reply-To: <487611.rc2774156535@nixpkgs.nixlore.dev>
References: <487611@nixpkgs.nixlore.dev> <487611.rc2774156535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487611#discussion_r2774874530
X-GitHub-Login: ScottCowe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/it/itm-decode/package.nix b/pkgs/by-name/it/itm-decode/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  postPatch = ''
> +    ln -s ${./Cargo.lock} Cargo.lock
> +  '';
> +
> +  meta = {
> +    description = "A tool to parse and dump ARM [ITM] packets";
> +    homepage = "https://github.com/rtic-scope/itm";

Changes applied in [15c5c75](https://github.com/NixOS/nixpkgs/pull/487611/commits/15c5c75e3bd84cd2e852acb42012f3b17fff3023)
