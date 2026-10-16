From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.9.0
Date: Fri, 16 Oct 2026 00:41:53 +0000
Message-ID: <557198.rc4289711298@nixpkgs.nixlore.dev>
In-Reply-To: <557198.patch.9e84c115a92e@nixpkgs.nixlore.dev>
References: <557198@nixpkgs.nixlore.dev> <557198.patch.9e84c115a92e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557198#discussion_r4289711298
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-drive-cli/package.nix b/pkgs/by-name/pr/proton-drive-cli/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ProtonDriveApps";
> +    repo = "sdk";
> +    tag = "cli/v${finalAttrs.version}";
> +    hash = "sha256-PzLNFh6gbCQ3XbQ6RvUyykGgUV2DM7R65pIxs5grSrY=";
> +  };
> +
> +  passthru = {

passthru is usually placed straight before meta
