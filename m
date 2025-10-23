From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-config-doctor: init at 0.3.8
Date: Thu, 23 Oct 2025 14:59:48 +0000
Message-ID: <454638.rc2455470911@nixpkgs.nixlore.dev>
In-Reply-To: <454638.patch.dfe229410ad9@nixpkgs.nixlore.dev>
References: <454638@nixpkgs.nixlore.dev> <454638.patch.dfe229410ad9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454638#discussion_r2455470911
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-config-doctor/package.nix b/pkgs/by-name/ku/kubectl-config-doctor/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-rsQSyeb8y14dKJpXP4MT+AtdWULawwF7hyLER0zbrE8=";
> +
> +  doCheck = false; # Package has no tests
> +
> +  passthru.updateScript = nix-update-script { };
> +

do versionCheckHook
