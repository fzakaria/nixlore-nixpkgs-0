From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] leet-helix: init at 0.2.3-unstable-2026-02-24
Date: Tue, 24 Feb 2026 03:05:13 +0000
Message-ID: <492301.rc2844233853@nixpkgs.nixlore.dev>
In-Reply-To: <492301.patch.52e826e1b4b0@nixpkgs.nixlore.dev>
References: <492301@nixpkgs.nixlore.dev> <492301.patch.52e826e1b4b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492301#discussion_r2844233853
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/leet-helix/package.nix b/pkgs/by-name/le/leet-helix/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    export HOME=$(mktemp -d)
> +  '';
> +
> +  doCheck = true;
> +
> +  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
> +
> +  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch=HEAD" ]; };


You still can keep unstable versioning if you prefer, but please start with the latest version number and then append the `-unstable-<date>` label
