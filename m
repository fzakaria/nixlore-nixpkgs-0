From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioptdevices: init at 2026.7.1
Date: Fri, 11 Sep 2026 11:38:21 +0000
Message-ID: <529027.rc3988749392@nixpkgs.nixlore.dev>
In-Reply-To: <529027.rc3988166894@nixpkgs.nixlore.dev>
References: <529027@nixpkgs.nixlore.dev> <529027.rc3988166894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529027#discussion_r3988749392
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioptdevices/default.nix b/pkgs/development/python-modules/aioptdevices/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  pname = "aioptdevices";
> +  version = "2026.7.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "ParemTech-Inc";
> +    repo = "aioptdevices";
> +    tag = "v2026.07.1";

Yes we should. They are considered equivalent by `packaging.version`.
