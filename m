From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wb32-dfu-updater: fix broken CMake 4 build
Date: Tue, 07 Oct 2025 19:26:03 +0000
Message-ID: <449615.rc2411671722@nixpkgs.nixlore.dev>
In-Reply-To: <449615.rc2411657251@nixpkgs.nixlore.dev>
References: <449615@nixpkgs.nixlore.dev> <449615.rc2411657251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449615#discussion_r2411671722
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wb/wb32-dfu-updater/package.nix b/pkgs/by-name/wb/wb32-dfu-updater/package.nix
> @@ -17,6 +17,8 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-DKsDVO00JFhR9hIZksFVJLRwC6PF9LCRpf++QywFO2w=";
>    };
>  
> +  patches = [ ./patches/fix-cmake4-build.patch ];

These are all not super complicated, and i don't really want to keep all the PRs hostage due to nits. I do however believe we should document upstream PRs because they may later give additional context once patches start failing to apply. A lot of these PRs are first contributions, and as such we should be patient, but also helpful.
