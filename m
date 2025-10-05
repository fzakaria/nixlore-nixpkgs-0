From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atuin-desktop: init at 0.1.3
Date: Sun, 05 Oct 2025 14:56:35 +0000
Message-ID: <448422.rc2404522454@nixpkgs.nixlore.dev>
In-Reply-To: <448422.patch.d34bcc2b5891@nixpkgs.nixlore.dev>
References: <448422@nixpkgs.nixlore.dev> <448422.patch.d34bcc2b5891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448422#discussion_r2404522454
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atuin-desktop/package.nix b/pkgs/by-name/at/atuin-desktop/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +        echo "  Shrinking rpath..."
> +        patchelf --shrink-rpath "$bin" || echo "  Failed to shrink rpath"
> +      fi
> +    done
> +  '';
> +
> +  meta = {
> +    description = "Atuin Desktop";

Could you flesh out the description a bit more? Maybe like

```suggestion
    description = "GUI application for creating executable runbooks with shell commands";
```
