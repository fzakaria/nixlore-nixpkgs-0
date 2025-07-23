From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vacuum-tube: init at 1.3.15
Date: Wed, 23 Jul 2025 10:17:46 +0000
Message-ID: <427703.rc2225076266@nixpkgs.nixlore.dev>
In-Reply-To: <427703.rc2225047808@nixpkgs.nixlore.dev>
References: <427703@nixpkgs.nixlore.dev> <427703.rc2225047808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427703#discussion_r2225076266
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vacuum-tube/package.nix b/pkgs/by-name/va/vacuum-tube/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "YouTube Leanback on the desktop, with enhancements";
> +    homepage = "https://github.com/shy1132/VacuumTube";
> +    mainProgram = "VacuumTube";
> +    license = licenses.mit;
> +    maintainers = with lib.maintainers; [ theCapypara ];
> +  };

So I asume just `with maintainers`? Or should I not use with at all here?
