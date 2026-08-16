From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wyoming-faster-whisper: 3.5.0 -> 3.6.0
Date: Sun, 16 Aug 2026 22:26:26 +0000
Message-ID: <553295.rc3792966504@nixpkgs.nixlore.dev>
In-Reply-To: <553295.patch.d67eee933524@nixpkgs.nixlore.dev>
References: <553295@nixpkgs.nixlore.dev> <553295.patch.d67eee933524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553295#discussion_r3792966504
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wy/wyoming-faster-whisper/package.nix b/pkgs/by-name/wy/wyoming-faster-whisper/package.nix
> @@ -6,14 +6,14 @@
> [...]
>      owner = "OHF-Voice";
>      repo = "wyoming-faster-whisper";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-+RmP552zsvWbxIpfhmKNdU4EZSeEImUdaF827g6Tuco=";
> +    hash = "sha256-E1B9Z0gcT5EnRFpfkPGV+c8uHwrpFYf9YqdZjgsnjNE=";
>    };
>  
>    build-system = with python3Packages; [

optional-dependencies need to be adjusted
