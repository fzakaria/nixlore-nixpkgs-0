From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] android-image-kitchen: init at 0-unstable-2025-10-17
Date: Mon, 06 Oct 2025 15:55:10 +0000
Message-ID: <449137.rc2407164551@nixpkgs.nixlore.dev>
In-Reply-To: <449137.patch.a2b7868c4e4c@nixpkgs.nixlore.dev>
References: <449137@nixpkgs.nixlore.dev> <449137.patch.a2b7868c4e4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449137#discussion_r2407164551
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/android-image-kitchen/package.nix b/pkgs/by-name/an/android-image-kitchen/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +    stdenv.cc.cc
> +  ];
> +
> +  patchPhase = ''

This should be done in postPatch
