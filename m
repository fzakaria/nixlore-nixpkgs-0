From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/test: init
Date: Fri, 22 Aug 2025 15:06:07 +0000
Message-ID: <435547.rc2293991199@nixpkgs.nixlore.dev>
In-Reply-To: <435547.patch.534d41ee9c97@nixpkgs.nixlore.dev>
References: <435547@nixpkgs.nixlore.dev> <435547.patch.534d41ee9c97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435547#discussion_r2293991199
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/test.yml b/.github/workflows/test.yml
> @@ -0,0 +1,108 @@
> [...]
> +        with:
> +          script: |
> +            require('./ci/github-script/prepare.js')({
> +              github,
> +              context,
> +              core,
> +              // Review comments will be posted by the main PR workflow on the pull_request_target event.
> +              dry: false

I added this here even though technically the prepare script does not post review comments, yet. But since this wouldn't result in a merge conflict with #435596, I am very likely to forget about it. Thus, I'll rather set it to false right now. It will become effective once #435596 is merged.
