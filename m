From: "linusemr618" <linusemr618@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.9.0
Date: Thu, 24 Sep 2026 12:57:21 +0000
Message-ID: <557198.rc4093847558@nixpkgs.nixlore.dev>
In-Reply-To: <557198.rc4026162624@nixpkgs.nixlore.dev>
References: <557198@nixpkgs.nixlore.dev> <557198.rc4026162624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557198#discussion_r4093847558
X-GitHub-Login: linusemr618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-drive-cli/package.nix b/pkgs/by-name/pr/proton-drive-cli/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +
> +  meta = {
> +    description = "Proton Drive command-line interface";
> +    homepage = "https://github.com/ProtonDriveApps/sdk/tree/main/cli";
> +    changelog = "https://github.com/ProtonDriveApps/sdk/blob/main/cli/CHANGELOG.md";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.linusemr618 ];
> +    platforms = lib.platforms.linux;

Done, thanks for testing. See my latest comment.
