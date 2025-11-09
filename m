From: "coolGi69" <coolGi69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] baballonia: init at 1.1.0.8
Date: Sun, 09 Nov 2025 04:06:24 +0000
Message-ID: <459868.rc2507592339@nixpkgs.nixlore.dev>
In-Reply-To: <459868.patch.f26157ad48fc@nixpkgs.nixlore.dev>
References: <459868@nixpkgs.nixlore.dev> <459868.patch.f26157ad48fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459868#discussion_r2507592339
X-GitHub-Login: coolGi69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/baballonia/package.nix b/pkgs/by-name/ba/baballonia/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +  };
> +
> +  dotnetSdk = dotnet.sdk;
> +  nugetDeps = ./deps.json;
> +  dotnetRuntime = dotnet.runtime;
> +  projectFile = "src/Baballonia.Desktop/Baballonia.Desktop.csproj";
> +
> +  runtimeDeps = baballoniaPrograms;

Currently testing locally, and this doesn't seem to be necessary. (Though, someone else should probably test this as well incase I made a mistake)\
So the `baballoniaPrograms` var could just be put into the build inputs.
