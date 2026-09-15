From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.9.0
Date: Tue, 15 Sep 2026 23:01:13 +0000
Message-ID: <557198.rc4020955058@nixpkgs.nixlore.dev>
In-Reply-To: <557198.patch.9e84c115a92e@nixpkgs.nixlore.dev>
References: <557198@nixpkgs.nixlore.dev> <557198.patch.9e84c115a92e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557198#discussion_r4020955058
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-drive-cli/package.nix b/pkgs/by-name/pr/proton-drive-cli/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +  libsecret,
> +  glib,
> +}:
> +let
> +  # Visit https://github.com/ProtonDriveApps/sdk/tags to find the versions.
> +  # The additional bun dependencies can be found in client/js/package.json.
> +  jsVersion = "0.21.0";
> +  bunAddPkgs = "'@xmldom/xmldom@^0.9.10' 'exifreader@^4.39.1'";

Why is this necessary? Is upstream missing deps?
