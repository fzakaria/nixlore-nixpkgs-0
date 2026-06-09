From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioptdevices: init at 2026.7.1
Date: Tue, 09 Jun 2026 16:09:56 +0000
Message-ID: <529027.rc3382141152@nixpkgs.nixlore.dev>
In-Reply-To: <529027.rc3382127781@nixpkgs.nixlore.dev>
References: <529027@nixpkgs.nixlore.dev> <529027.rc3382127781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529027#discussion_r3382141152
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioptdevices/default.nix b/pkgs/development/python-modules/aioptdevices/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  pname = "aioptdevices";
> +  version = "2026.3.2";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "ParemTech-Inc";
> +    repo = "aioptdevices";
> +    tag = "v2026.03.2";

Unfortunately, they're different. The version is `2026.3.2`, but it's tagged in git as `2026.03.2`
