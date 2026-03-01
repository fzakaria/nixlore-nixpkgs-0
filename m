From: "Ra77a3l3-jar" <Ra77a3l3-jar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steelix: init at 25.07-unstable-2026-03-01
Date: Sun, 01 Mar 2026 15:33:46 +0000
Message-ID: <493073.rc2869249767@nixpkgs.nixlore.dev>
In-Reply-To: <493073.rc2868387417@nixpkgs.nixlore.dev>
References: <493073@nixpkgs.nixlore.dev> <493073.rc2868387417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493073#discussion_r2869249767
X-GitHub-Login: Ra77a3l3-jar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steelix/package.nix b/pkgs/by-name/st/steelix/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "steelix";
> +  version = "25.07-unstable-2026-02-24";
> +
> +  src = fetchFromGitHub {
> +    owner = "mattwparas";
> +    repo = "helix";
> +    rev = "df8f82a548fd018e9d040ff7b379ed177ff8809c";

I have updated to the latest commit and i have chnaged the PR title.
Let me know if there are any other changes to be made.
