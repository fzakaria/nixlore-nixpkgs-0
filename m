From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chains: init at 1.6.3
Date: Fri, 27 Mar 2026 02:11:40 +0000
Message-ID: <503561.rc2998611753@nixpkgs.nixlore.dev>
In-Reply-To: <503561.patch.eae484f4e897@nixpkgs.nixlore.dev>
References: <503561@nixpkgs.nixlore.dev> <503561.patch.eae484f4e897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503561#discussion_r2998611753
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chains/package.nix b/pkgs/by-name/ch/chains/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +        hash = "sha256-tFEQFdL+249LPEcJEUSxJ8FWmHzBo9hHMZUrxVcSRuU=";
> +      }
> +    else
> +      runCommand "fetch-chains"
> +        {
> +          name = "chains.appimage";
> +          nativeBuildInputs = [
> +            curl

```suggestion
            curlMinimal
```
