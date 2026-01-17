From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stuntrally: 2.7 -> 3.3, modernize, and move to by name; ogre-next: init at 3.0.0
Date: Sat, 17 Jan 2026 08:15:13 +0000
Message-ID: <445054.rc2700765041@nixpkgs.nixlore.dev>
In-Reply-To: <445054.patch.5e88eb2014a6@nixpkgs.nixlore.dev>
References: <445054@nixpkgs.nixlore.dev> <445054.patch.5e88eb2014a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445054#discussion_r2700765041
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stuntrally/mygui.nix b/pkgs/by-name/st/stuntrally/mygui.nix
> @@ -0,0 +1,65 @@
> [...]
> +  cmakeFlags = [
> +    (lib.cmakeBool "MYGUI_BUILD_DEMOS" false)
> +    (lib.cmakeBool "MYGUI_BUILD_TOOLS" false)
> +    (lib.cmakeBool "MYGUI_DONT_USE_OBSOLETE" true)
> +    (lib.cmakeFeature "MYGUI_RENDERSYSTEM" "8")
> +  ];
> +
> +  meta = {

mainProgram = "stuntrally3";
