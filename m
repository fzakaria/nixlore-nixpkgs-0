From: "PhiliPdB" <PhiliPdB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.8.0
Date: Wed, 01 Jul 2026 20:42:07 +0000
Message-ID: <530138.rc3508921544@nixpkgs.nixlore.dev>
In-Reply-To: <530138.rc3456541148@nixpkgs.nixlore.dev>
References: <530138@nixpkgs.nixlore.dev> <530138.rc3456541148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530138#discussion_r3508921544
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-drive-cli/package.nix b/pkgs/by-name/pr/proton-drive-cli/package.nix
> @@ -0,0 +1,159 @@
> [...]
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "ProtonDriveApps";
> +    repo = "sdk";
> +    tag = "cli/v${finalAttrs.version}";

Sorry for not coming back to this earlier. That' s really nice! With the current state I also cannot reproduce my nixpkgs-review issues anymore. I think if we keep pointing to the current commit (or retarget to the newest one) the version can be `0.4.6-unstable-<commit-date>`[^1] and this would be good to merge imo.

[^1]: [See versioning](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning)
