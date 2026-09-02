From: "GIP2000" <GIP2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] typescript: 5.9.3 -> 7.0.2
Date: Wed, 02 Sep 2026 19:39:01 +0000
Message-ID: <558890.rc3917940821@nixpkgs.nixlore.dev>
In-Reply-To: <558890.rc3917379038@nixpkgs.nixlore.dev>
References: <558890@nixpkgs.nixlore.dev> <558890.rc3917379038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558890#discussion_r3917940821
X-GitHub-Login: GIP2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typescript_5/package.nix b/pkgs/by-name/ty/typescript_5/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +  doInstallCheck = true;
> +  versionCheckProgram = "${placeholder "out"}/bin/tsc";
> +
> +  passthru = {
> +    updateScript = nix-update-script {
> +      extraArgs = [
> +        "--version-regex=^v([\\d.]+)$"

Can we just remove the update script wholesale? its not like there are going to be more udpates to typescript_5 anyways.
