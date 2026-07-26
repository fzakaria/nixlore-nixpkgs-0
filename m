From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.arch-web: Jailbreak to allow latest http-client-tls
Date: Sun, 26 Jul 2026 11:17:35 +0000
Message-ID: <545911.rc3652359045@nixpkgs.nixlore.dev>
In-Reply-To: <545911.patch.5df69cc62169@nixpkgs.nixlore.dev>
References: <545911@nixpkgs.nixlore.dev> <545911.patch.5df69cc62169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545911#discussion_r3652359045
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -312,6 +312,9 @@ with haskellLib;
>    ### END HASKELL-LANGUAGE-SERVER SECTION ###
>    ###########################################
> 
> +  # 2026-07-26: Too strict bounds on http-client-tls < 0.11
> +  arch-web = doJailbreak super.arch-web;

```suggestion
  # 2026-07-26: Allow http-client-tls 0.4
  # https://github.com/berberman/arch-web/pull/20
  arch-web = doJailbreak super.arch-web;
```
