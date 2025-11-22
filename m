From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fava-investor: init at 1.0.1
Date: Sat, 22 Nov 2025 01:24:18 +0000
Message-ID: <461746.rc2551575053@nixpkgs.nixlore.dev>
In-Reply-To: <461746.patch.b7fed2886267@nixpkgs.nixlore.dev>
References: <461746@nixpkgs.nixlore.dev> <461746.patch.b7fed2886267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461746#discussion_r2551575053
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fava-investor/default.nix b/pkgs/development/python-modules/fava-investor/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  meta = {
> +    description = "Comprehensive set of reports, analyses, and tools for investments, for Beancount and Fava";
> +    homepage = "https://github.com/redstreet/fava_investor";
> +    changelog = "https://github.com/redstreet/fava_investor/blob/main/CHANGELOG.md";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ ambroisie ];
> +  };

I wonder if a mainProgram could be added as it seems that there is a `investor` command: https://github.com/redstreet/fava_investor#running-on-the-command-line
