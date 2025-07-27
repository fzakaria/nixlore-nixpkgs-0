From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixseparatedebuginfod2: init package and module
Date: Sun, 27 Jul 2025 14:28:21 +0000
Message-ID: <428845.rc2234009911@nixpkgs.nixlore.dev>
In-Reply-To: <428845.patch.22bb61d1f848@nixpkgs.nixlore.dev>
References: <428845@nixpkgs.nixlore.dev> <428845.patch.22bb61d1f848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428845#discussion_r2234009911
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixseparatedebuginfod2/package.nix b/pkgs/by-name/ni/nixseparatedebuginfod2/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  meta = with lib; {
> +    description = "Downloads and provides debug symbols and source code for nix derivations to gdb and other debuginfod-capable debuggers as needed";
> +    homepage = "https://github.com/symphorien/nixseparatedebuginfod2";
> +    license = licenses.gpl3Only;
> +    maintainers = [ maintainers.symphorien ];
> +    platforms = platforms.linux;
> +    mainProgram = "nixseparatedebuginfod2";
> +  };

```suggestion
  meta = {
    description = "Downloads and provides debug symbols and source code for nix derivations to gdb and other debuginfod-capable debuggers as needed";
    homepage = "https://github.com/symphorien/nixseparatedebuginfod2";
    license = lib.licenses.gpl3Only;
    maintainers = [ lib.maintainers.symphorien ];
    platforms = lib.platforms.linux;
    mainProgram = "nixseparatedebuginfod2";
  };
```
