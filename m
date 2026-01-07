From: "obreitwi" <obreitwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotlin-lsp: init at 0.253.10629
Date: Wed, 07 Jan 2026 21:52:25 +0000
Message-ID: <435169.rc2670189130@nixpkgs.nixlore.dev>
In-Reply-To: <435169.patch.8713d58358e2@nixpkgs.nixlore.dev>
References: <435169@nixpkgs.nixlore.dev> <435169.patch.8713d58358e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435169#discussion_r2670189130
X-GitHub-Login: obreitwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kotlin-lsp/package.nix b/pkgs/by-name/ko/kotlin-lsp/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +let
> +  system = stdenv.hostPlatform.system;
> +  platformSuffix =
> +    {
> +      "x86_64-linux" = "linux-x64";
> +      "aarch64-linux" = "linux-aarch64";
> +      "x86_64-darwin" = "macos-x64";
> +      "aarch64-darwin" = "macos-aarch64";

The platform suffix for mac is not correct:

```suggestion
      "x86_64-darwin" = "mac-x64";
      "aarch64-darwin" = "mac-aarch64";
```
