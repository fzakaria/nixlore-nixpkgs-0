From: "linusemr618" <linusemr618@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.9.0
Date: Fri, 16 Oct 2026 12:09:24 +0000
Message-ID: <557198.rc4294491740@nixpkgs.nixlore.dev>
In-Reply-To: <557198.rc4289711298@nixpkgs.nixlore.dev>
References: <557198@nixpkgs.nixlore.dev> <557198.rc4289711298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557198#discussion_r4294491740
X-GitHub-Login: linusemr618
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

Done 👍
