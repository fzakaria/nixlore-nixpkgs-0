From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phira-mp: init at 0.1.0-unstable-2025-06-10
Date: Fri, 25 Jul 2025 05:44:10 +0000
Message-ID: <428178.rc2230202529@nixpkgs.nixlore.dev>
In-Reply-To: <428178.patch.20b47638b46c@nixpkgs.nixlore.dev>
References: <428178@nixpkgs.nixlore.dev> <428178.patch.20b47638b46c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428178#discussion_r2230202529
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phira-mp/package.nix b/pkgs/by-name/ph/phira-mp/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  buildInputs = [ openssl ];
> +
> +  meta = {
> +    description = "Multiplayer server for the rhythm game Phira";
> +    homepage = "https://github.com/TeamFlos/phira-mp";
> +    maintainers = with lib.maintainers; [ ulysseszhan ];
> +    license = lib.licenses.free; # https://github.com/TeamFlos/phira-mp/issues/7

While there's neither license file nor headers or even metadata about licenses, it's unfree
```suggestion
    license = lib.licenses.unfree; # https://github.com/TeamFlos/phira-mp/issues/7
```
