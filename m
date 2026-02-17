From: "joshgodsiff" <joshgodsiff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] smithy-cli: init at version 1.67.0
Date: Tue, 17 Feb 2026 23:57:55 +0000
Message-ID: <486815.rc2819641858@nixpkgs.nixlore.dev>
In-Reply-To: <486815.rc2774236913@nixpkgs.nixlore.dev>
References: <486815@nixpkgs.nixlore.dev> <486815.rc2774236913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486815#discussion_r2819641858
X-GitHub-Login: joshgodsiff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smithy-cli/package.nix b/pkgs/by-name/sm/smithy-cli/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +  fetchzip,
> +  jdk17,
> +  testers,
> +  runCommand,
> +  writeText,
> +}:
> +
> +let

Re-review pls?
