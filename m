From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tfctl: init at 0.16.5
Date: Tue, 30 Sep 2025 20:28:36 +0000
Message-ID: <447549.rc2392759679@nixpkgs.nixlore.dev>
In-Reply-To: <447549@nixpkgs.nixlore.dev>
References: <447549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447549#discussion_r2392759679
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7064,6 +7064,8 @@ with pkgs;
>    texinfo = texinfo7;
>    texinfoInteractive = texinfo.override { interactive = true; };
>  
> +  tfctl = callPackage ../applications/networking/cluster/tfctl { };
> +

We should move this package to `pkgs/by-name/tf/tfctl` as this is the new way to organize derivations
```suggestion
```
