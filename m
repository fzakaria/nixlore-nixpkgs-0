From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.9.0
Date: Mon, 14 Sep 2026 12:12:07 +0000
Message-ID: <557198.rc4004983159@nixpkgs.nixlore.dev>
In-Reply-To: <557198.patch.9e84c115a92e@nixpkgs.nixlore.dev>
References: <557198@nixpkgs.nixlore.dev> <557198.patch.9e84c115a92e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557198#discussion_r4004983159
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-drive-cli/package.nix b/pkgs/by-name/pr/proton-drive-cli/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +  # visit https://github.com/ProtonDriveApps/sdk/tags to find the versions and hashes
> +  jsVersion = "0.21.0"; # tag js/v${jsVersion}; CHANGEME for updates
> +  commitHash = "5491f2e"; # short hash of tag cli/v${version}; CHANGEME for updates
> +  bunAddPkgs = "'@xmldom/xmldom@^0.9.10' 'exifreader@^4.39.1'"; # optionalDependencies in client/js/package.json; CHANGEME for updates
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "proton-drive-cli";
> +  version = "0.8.0"; # tag cli/v${version}; CHANGEME for updates

```suggestion
  version = "0.8.0";
```
