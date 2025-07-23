From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steampipe: 2.0.1 -> 2.1.0
Date: Wed, 23 Jul 2025 19:55:42 +0000
Message-ID: <425952.rc2226515533@nixpkgs.nixlore.dev>
In-Reply-To: <425952.patch.332abf6c6ca8@nixpkgs.nixlore.dev>
References: <425952@nixpkgs.nixlore.dev> <425952.patch.332abf6c6ca8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425952#discussion_r2226515533
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steampipe/package.nix b/pkgs/by-name/st/steampipe/package.nix
> @@ -40,6 +40,10 @@ buildGoModule rec {
>    ldflags = [
>      "-s"
>      "-w"
> +    "-X main.version=${version}"

Note for reviewers: fixed `steampipe --version` output
