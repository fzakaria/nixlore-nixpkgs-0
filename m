From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.formulas: init at 1.3.4
Date: Fri, 14 Aug 2026 10:35:21 +0000
Message-ID: <552348.rc3782983082@nixpkgs.nixlore.dev>
In-Reply-To: <552348.patch.3f59e8858f88@nixpkgs.nixlore.dev>
References: <552348@nixpkgs.nixlore.dev> <552348.patch.3f59e8858f88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552348#discussion_r3782983082
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/formulas/default.nix b/pkgs/development/python-modules/formulas/default.nix
> @@ -0,0 +1,146 @@
> [...]
> +let
> +  excelDeps = [
> +    dictdiffer
> +    ezodf
> +    lxml
> +    openpyxl
> +  ];
> +in

imo its better to move this let bind to where its used below
