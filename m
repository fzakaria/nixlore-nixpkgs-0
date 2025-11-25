From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages.cudnn-frontend: 1.9.0 -> 1.16.0
Date: Tue, 25 Nov 2025 13:10:56 +0000
Message-ID: <464779.rc2559939514@nixpkgs.nixlore.dev>
In-Reply-To: <464779.patch.3803d65740c5@nixpkgs.nixlore.dev>
References: <464779@nixpkgs.nixlore.dev> <464779.patch.3803d65740c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464779#discussion_r2559939514
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix b/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
> @@ -106,6 +98,8 @@ backendStdenv.mkDerivation (finalAttrs: {
>      nlohmann_json
>    ];
>  
> +  # TODO(@connorbaker): I'm using this incorrectly to build the executables which would allow us to test functionality,
> +  # rather than to indicate the checkPhase will actually run.

Huh? Is it something like `make test` producing test executables but not running htem?
