From: "lucasbergman" <lucasbergman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openarc: init at 1.3.0
Date: Mon, 09 Mar 2026 15:54:18 +0000
Message-ID: <479404.rc2906331536@nixpkgs.nixlore.dev>
In-Reply-To: <479404.rc2898496567@nixpkgs.nixlore.dev>
References: <479404@nixpkgs.nixlore.dev> <479404.rc2898496567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479404#discussion_r2906331536
X-GitHub-Login: lucasbergman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openarc/package.nix b/pkgs/by-name/op/openarc/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +      --prefix PATH : ${
> +        lib.makeBinPath [
> +          openssl
> +          python3
> +        ]
> +      }
> +  '';
> +

Delightful, thank you! Added the new Python dependency as commit 6f33266.
