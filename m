From: "RhydianJenkins" <RhydianJenkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tableplus: 0.1.284 -> 0.1.296
Date: Thu, 09 Apr 2026 19:11:37 +0000
Message-ID: <508352.rc3060114361@nixpkgs.nixlore.dev>
In-Reply-To: <508352.rc3059169899@nixpkgs.nixlore.dev>
References: <508352@nixpkgs.nixlore.dev> <508352.rc3059169899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508352#discussion_r3060114361
X-GitHub-Login: RhydianJenkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tableplus/linux.nix b/pkgs/by-name/ta/tableplus/linux.nix
> @@ -22,11 +22,11 @@
> [...]
>    pname = "tableplus";
> -  version = "0.1.284";
> +  version = "0.1.296";
>  
>    src = fetchurl {
> -    url = "https://web.archive.org/web/20251230232124/https://deb.tableplus.com/debian/22/pool/main/t/tableplus/tableplus_${finalAttrs.version}_amd64.deb";
> -    hash = "sha256-TrYRRpjSVRD721XEd0gwGPv4RNq/uwaswPW2J8oVjXQ=";
> +    url = "https://deb.tableplus.com/debian/22/pool/main/t/tableplus/tableplus_${finalAttrs.version}_amd64.deb";

No problem! There's probably places in nixpkgs that have links that need fixing due to upstream updates...

Annoyingly you'll have to [save the web archive page yourself](https://help.archive.org/help/save-pages-in-the-wayback-machine/).
