From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slang-server: init at 0.1.5
Date: Fri, 16 Jan 2026 02:36:07 +0000
Message-ID: <477132.rc2696645568@nixpkgs.nixlore.dev>
In-Reply-To: <477132.patch.37a3d807660d@nixpkgs.nixlore.dev>
References: <477132@nixpkgs.nixlore.dev> <477132.patch.37a3d807660d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477132#discussion_r2696645568
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slang-server/package.nix b/pkgs/by-name/sl/slang-server/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A SystemVerilog language server based on the Slang library.";
> +    homepage = "https://hudson-trading.github.io/slang-server";
> +    mainProgram = "slang-server";
> +    license = licenses.mit;
> +    broken = stdenv.hostPlatform.isDarwin;
> +  };

```suggestion
  meta = {
    description = "A SystemVerilog language server based on the Slang library.";
    homepage = "https://hudson-trading.github.io/slang-server";
    mainProgram = "slang-server";
    license = lib.licenses.mit;
    broken = stdenv.hostPlatform.isDarwin;
  };
```
