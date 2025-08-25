From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] objection: init at 1.12.3
Date: Mon, 25 Aug 2025 03:18:22 +0000
Message-ID: <436279.rc2297007588@nixpkgs.nixlore.dev>
In-Reply-To: <436279.patch.543ad25765ab@nixpkgs.nixlore.dev>
References: <436279@nixpkgs.nixlore.dev> <436279.patch.543ad25765ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436279#discussion_r2297007588
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/litecli/default.nix b/pkgs/development/python-modules/litecli/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  meta = with lib; {
> +    description = "CLI for SQLite Databases with auto-completion and syntax highlighting";
> +    homepage = "https://github.com/dbcli/litecli";
> +    changelog = "https://github.com/dbcli/litecli/releases/tag/v${version}";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ nullstring1 ];
> +    mainProgram = "litecli";
> +  };

```suggestion
  meta = {
    description = "CLI for SQLite Databases with auto-completion and syntax highlighting";
    homepage = "https://github.com/dbcli/litecli";
    changelog = "https://github.com/dbcli/litecli/releases/tag/v${version}";
    license = lib.licenses.bsd3;
    maintainers = with lib.maintainers; [ nullstring1 ];
    mainProgram = "litecli";
  };
```
