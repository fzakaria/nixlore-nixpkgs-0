From: "adamcik" <adamcik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: use production channel
Date: Tue, 08 Sep 2026 16:41:19 +0000
Message-ID: <558549.rc3960184692@nixpkgs.nixlore.dev>
In-Reply-To: <558549.rc3935223355@nixpkgs.nixlore.dev>
References: <558549@nixpkgs.nixlore.dev> <558549.rc3935223355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558549#discussion_r3960184692
X-GitHub-Login: adamcik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -4,7 +4,7 @@
>    bun,
>    darwin,
>    fetchFromGitHub,
> -  makeBinaryWrapper,
> +  makeWrapper,

Fixed now: https://github.com/NixOS/nixpkgs/pull/558549/changes#diff-ec100addb8c965b3c4e43d960fb32e50d97b7fabc98ca4afd4124f9ef091de9cR171
