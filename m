From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ufbt: init at 0.2.6
Date: Mon, 16 Mar 2026 23:00:42 +0000
Message-ID: <498413.rc2943461243@nixpkgs.nixlore.dev>
In-Reply-To: <498413.patch.ef1f8e835df6@nixpkgs.nixlore.dev>
References: <498413@nixpkgs.nixlore.dev> <498413.patch.ef1f8e835df6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498413#discussion_r2943461243
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uf/ufbt/package.nix b/pkgs/by-name/uf/ufbt/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +      colorlog
> +    ]
> +  );
> +in
> +python3Packages.buildPythonApplication rec {
> +  pname = "ufbt";
> +  version = "0.2.6";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
