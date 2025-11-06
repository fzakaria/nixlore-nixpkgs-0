From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers: remove freezeboy
Date: Thu, 06 Nov 2025 19:51:46 +0000
Message-ID: <459237.rc2500598942@nixpkgs.nixlore.dev>
In-Reply-To: <459237.rc2500574908@nixpkgs.nixlore.dev>
References: <459237@nixpkgs.nixlore.dev> <459237.rc2500574908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459237#discussion_r2500598942
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yamlloader/default.nix b/pkgs/development/python-modules/yamlloader/default.nix
> @@ -1,25 +1,24 @@
> [...]
>  
> -  disabled = pythonOlder "3.7";
> -
> -  src = fetchPypi {
> -    inherit pname version;
> -    hash = "sha256-wQrBMhpiaxyosJ0/Ov6YVbgYORxZmSp2tl5KLZXqxBs=";
> +  src = fetchFromGitHub {
> +    owner = "Phynix";

> Aren't those changes from #459226? I guess you meant to just remove freezeboy in this one, and do the changes and add yourself as maintainer in the other PR?

Yes, that's what I meant to do. I'll investigate.
