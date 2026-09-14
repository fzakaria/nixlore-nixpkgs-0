From: "linusemr618" <linusemr618@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.9.0
Date: Mon, 14 Sep 2026 18:08:38 +0000
Message-ID: <557198.rc4008117406@nixpkgs.nixlore.dev>
In-Reply-To: <557198.rc4004982154@nixpkgs.nixlore.dev>
References: <557198@nixpkgs.nixlore.dev> <557198.rc4004982154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557198#discussion_r4008117406
X-GitHub-Login: linusemr618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-drive-cli/package.nix b/pkgs/by-name/pr/proton-drive-cli/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +  bun,
> +  libsecret,
> +  glib,
> +}:
> +let
> +  # visit https://github.com/ProtonDriveApps/sdk/tags to find the versions and hashes
> +  jsVersion = "0.21.0"; # tag js/v${jsVersion}; CHANGEME for updates
> +  commitHash = "5491f2e"; # short hash of tag cli/v${version}; CHANGEME for updates

Yes, that actually also makes the build process easier, since I can now just set env variables and use the upstream build script. It only affects the output of `proton-drive --version`.
