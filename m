From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freecad: dependencies cleanup
Date: Thu, 04 Dec 2025 12:41:13 +0000
Message-ID: <451074.rc2588921551@nixpkgs.nixlore.dev>
In-Reply-To: <451074.patch.69b1583520e8@nixpkgs.nixlore.dev>
References: <451074@nixpkgs.nixlore.dev> <451074.patch.69b1583520e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451074#discussion_r2588921551
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
> @@ -162,7 +142,6 @@ freecad-utils.makeCustomizable (
>          "--set COIN_GL_NO_CURRENT_CONTEXT_CHECK 1"
>          "--prefix PATH : ${binPath}"
>          "--prefix PYTHONPATH : ${python3Packages.makePythonPath pythonDeps}"
> -        "\${gappsWrapperArgs[@]}"

potential regression in https://github.com/NixOS/nixpkgs/issues/467783
