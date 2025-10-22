From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wheelwizard: init at 2.3.3
Date: Wed, 22 Oct 2025 09:28:53 +0000
Message-ID: <451649.rc2451178993@nixpkgs.nixlore.dev>
In-Reply-To: <451649.patch.fedf6ea39740@nixpkgs.nixlore.dev>
References: <451649@nixpkgs.nixlore.dev> <451649.patch.fedf6ea39740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451649#discussion_r2451178993
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/wheelwizard/package.nix b/pkgs/by-name/wh/wheelwizard/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    rm .config/dotnet-tools.json
> +  '';
> +
> +  projectFile = "WheelWizard.sln";
> +  buildType = "Release";
> +  dotnet-sdk = dotnetCorePackages.sdk_8_0-bin;
> +  dotnet-runtime = dotnetCorePackages.runtime_8_0-bin;
> +  dotnet-tools = [ ];

do we need this empty?
