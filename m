From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson-tm-t88vi: init at 3.0.0.0
Date: Sat, 29 Nov 2025 22:22:14 +0000
Message-ID: <446904.rc2573226633@nixpkgs.nixlore.dev>
In-Reply-To: <446904.patch.ac07cc261b80@nixpkgs.nixlore.dev>
References: <446904@nixpkgs.nixlore.dev> <446904.patch.ac07cc261b80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446904#discussion_r2573226633
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epson-tm-t88vi/package.nix b/pkgs/by-name/ep/epson-tm-t88vi/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  meta = {
> +    description = "EPSON TM Series T88VI Series Printer Driver for Linux";
> +    downloadPage = "https://epson.com/Support/Point-of-Sale/OmniLink-Printers/Epson-TM-T88VI-Series/s/SPT_C31CE94061?review-filter=Linux";
> +    homepage = "https://www.epson.com/";
> +    license = lib.licenses.gpl2Only;
> +    platforms = lib.platforms.linux;
> +    maintainers = [ lib.maintainers.allsimon ];

```suggestion
    maintainers = with lib.maintainers; [ allsimon ];
```
opinionated: I'd change this to a with lib.maintainers for more consistency
