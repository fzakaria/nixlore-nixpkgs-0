From: "RhydianJenkins" <RhydianJenkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tableplus: 0.1.284 -> 0.1.296
Date: Thu, 09 Apr 2026 16:11:05 +0000
Message-ID: <508352.rc3059169899@nixpkgs.nixlore.dev>
In-Reply-To: <508352.patch.5bf68e9f7e45@nixpkgs.nixlore.dev>
References: <508352@nixpkgs.nixlore.dev> <508352.patch.5bf68e9f7e45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508352#discussion_r3059169899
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

We should use a web archive link for this. When the tableplus team releases an update, they do not keep the old versions publicly accessible which will break builds.
