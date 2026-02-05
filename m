From: "samfundev" <samfundev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Grayjay: 13 -> 16
Date: Thu, 05 Feb 2026 18:11:28 +0000
Message-ID: <487190.rc2770483486@nixpkgs.nixlore.dev>
In-Reply-To: <487190.patch.c5935af86274@nixpkgs.nixlore.dev>
References: <487190@nixpkgs.nixlore.dev> <487190.patch.c5935af86274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487190#discussion_r2770483486
X-GitHub-Login: samfundev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grayjay/package.nix b/pkgs/by-name/gr/grayjay/package.nix
> @@ -41,13 +41,13 @@
> [...]
> +  version = "16";
>    src = fetchFromGitLab {
>      domain = "gitlab.futo.org";
>      owner = "videostreaming";
>      repo = "Grayjay.Desktop";
>      tag = version;
> -    hash = "sha256-cnOhyaeoDXPaeRJnJpx1HcegWitcfMJe/vezxZ/zpFQ=";
> +    hash = "sha256-g7q59lh4h9G3WX1v29lTyavCaZpWpgmqAf1nl91qk3Q=";

Unfortunately, grayjay retagged 16. Here's the new hash:
```suggestion
    hash = "sha256-2PCa9nP98htK9p5N6QPPZT6aYqaoAEBmag9JGnoujso=";
```
