From: "makuru-org" <makuru-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS fails to boot
Date: Wed, 04 Nov 2026 21:36:11 +0000
Message-ID: <578910.c6642724553@nixpkgs.nixlore.dev>
In-Reply-To: <578910@nixpkgs.nixlore.dev>
References: <578910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578910#issuecomment-6642724553
X-GitHub-Login: makuru-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can reproduce with `lockdown=confidentiality` enabled.

> 5\. I had these in my config
>         ```
>         kernelParams = [
>          "module.sig_enforce=1"
>          "lockdown=confidentiality"
>         ];
>         ```
>         
>         
>             
>               
>             
>         
>               
>             
>         
>             
>           
>         Removing these fixed it. But not sure what changed from `26.11.20261015.fe13242` to `26.11.20261020.02c087f` because it was working with these enabled before.
