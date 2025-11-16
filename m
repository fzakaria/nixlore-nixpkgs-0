From: "Daru-san" <Daru-san@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pasfmt: init at 0.7.0
Date: Sun, 16 Nov 2025 19:21:10 +0000
Message-ID: <460632.rc2532174612@nixpkgs.nixlore.dev>
In-Reply-To: <460632.rc2530100860@nixpkgs.nixlore.dev>
References: <460632@nixpkgs.nixlore.dev> <460632.rc2530100860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460632#discussion_r2532174612
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pasfmt/package.nix b/pkgs/by-name/pa/pasfmt/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    description = "Delphi/Pascal code formatter";
> +    homepage = "https://github.com/integrated-application-development/pasfmt";
> +    changelog = "https://github.com/integrated-application-development/pasfmt/blob/${src.rev}/CHANGELOG.md";
> +    license = lib.licenses.lgpl3;
> +    maintainers = with lib.maintainers; [ daru-san ];
> +    mainProgram = "pasfmt";
> +  };
> +}

Thanks. I've updated the derivation.
