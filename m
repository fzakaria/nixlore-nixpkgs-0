From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rgl: init at 0.17.0
Date: Fri, 19 Dec 2025 11:38:09 +0000
Message-ID: <469914.rc2634817480@nixpkgs.nixlore.dev>
In-Reply-To: <469914.patch.78d939d62468@nixpkgs.nixlore.dev>
References: <469914@nixpkgs.nixlore.dev> <469914.patch.78d939d62468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469914#discussion_r2634817480
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rg/rgl/package.nix b/pkgs/by-name/rg/rgl/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-/BeT18tIucgq1b5js+7QX0d1OyF5drNWMAFtv+g/XtM=";
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +
> +  versionCheckProgram = "${placeholder "out"}/bin/${meta.mainProgram}";

This line is redundant as it's the default behavior, please remove it.

Reference: https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook
