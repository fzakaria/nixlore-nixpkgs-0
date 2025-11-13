From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tkey-ssh-agent: Add versionCheckHook
Date: Thu, 13 Nov 2025 03:13:38 +0000
Message-ID: <461060.rc2521106054@nixpkgs.nixlore.dev>
In-Reply-To: <461060.patch.d0312869279f@nixpkgs.nixlore.dev>
References: <461060@nixpkgs.nixlore.dev> <461060.patch.d0312869279f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461060#discussion_r2521106054
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tk/tkey-ssh-agent/package.nix b/pkgs/by-name/tk/tkey-ssh-agent/package.nix
> @@ -5,6 +5,7 @@
>    gitUpdater,
>    testers,
>    tkey-ssh-agent,
> +  versionCheckHook,
>  }:
>  
>  buildGoModule rec {

Same as https://github.com/NixOS/nixpkgs/pull/461058#discussion_r2521103783, recommend to switch to finalAttrs
