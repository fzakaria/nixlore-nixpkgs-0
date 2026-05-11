From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer: correct comment in tools.nix
Date: Mon, 11 May 2026 22:44:29 +0000
Message-ID: <519084.rc3222606648@nixpkgs.nixlore.dev>
In-Reply-To: <519084.patch.6cc28f79f8e1@nixpkgs.nixlore.dev>
References: <519084@nixpkgs.nixlore.dev> <519084.patch.6cc28f79f8e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519084#discussion_r3222606648
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
> @@ -76,7 +76,7 @@ let
>      {
>        inputs = {
>          # This is pointing to an unstable release.
> -        # If you prefer a stable release instead, you can this to the latest number shown here: https://nixos.org/download
> +        # If you prefer a stable release instead, you can change this to the latest number shown here: https://nixos.org/download

```suggestion
        # If you prefer a stable release instead, you can change the word unstable to the latest number shown here: https://nixos.org/download
```
