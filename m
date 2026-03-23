From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6, pyside6: 6.10 -> 6.11
Date: Mon, 23 Mar 2026 16:06:31 +0000
Message-ID: <502680.rc2976024285@nixpkgs.nixlore.dev>
In-Reply-To: <502680.patch.0698f1c1e614@nixpkgs.nixlore.dev>
References: <502680@nixpkgs.nixlore.dev> <502680.patch.0698f1c1e614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502680#discussion_r2976024285
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyside6/default.nix b/pkgs/development/python-modules/pyside6/default.nix
> @@ -8,6 +8,7 @@
>    pythonImportsCheckHook,
>    moveBuildTree,
>    shiboken6,
> +  shiboken6-generator,

That is not being used 😅
