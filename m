From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: have eval.full return the report as displayed in CI
Date: Sun, 07 Sep 2025 12:15:47 +0000
Message-ID: <440895.rc2328659040@nixpkgs.nixlore.dev>
In-Reply-To: <440895.rc2328649489@nixpkgs.nixlore.dev>
References: <440895@nixpkgs.nixlore.dev> <440895.rc2328649489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440895#discussion_r2328659040
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/default.nix b/ci/eval/default.nix
> @@ -267,6 +267,8 @@ let
>        chunkSize ? 5000,
>        quickTest ? false,
>        baseline,
> +      # Whether to run the report or not
> +      report ? false,

Sure.
