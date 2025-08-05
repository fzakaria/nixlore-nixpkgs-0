From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ctrld: init at 1.4.5
Date: Tue, 05 Aug 2025 21:57:57 +0000
Message-ID: <431210.rc2255428355@nixpkgs.nixlore.dev>
In-Reply-To: <431210.r3089838066@nixpkgs.nixlore.dev>
References: <431210@nixpkgs.nixlore.dev> <431210.r3089838066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431210#discussion_r2255428355
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/OWNERS b/ci/OWNERS
> @@ -500,3 +500,7 @@ pkgs/by-name/te/teleport*   @arianvp @justinas @sigma @tomberek @freezeboy @tech
>  
>  # Warp-terminal
>  pkgs/by-name/wa/warp-terminal/  @emilytrau @imadnyc @donteatoreo @johnrtitor
> +
> +# CtrlD DNS
> +pkgs/by-name/ct/ctrld/package.nix           @GustavoWidman
> +nixos/modules/services/networking/ctrld.nix @GustavoWidman

AFAIK, you dont need to add yourself into the `ci/OWNERS` file, because the CI will already ask you for review when someone wants to change your derivation, as long as you are within the maintainers list

```suggestion
```
