From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/bot: migrate nixpkgs-merge-bot to GHA
Date: Sun, 12 Oct 2025 08:16:23 +0000
Message-ID: <451168.rc2423399982@nixpkgs.nixlore.dev>
In-Reply-To: <451168.rc2423201359@nixpkgs.nixlore.dev>
References: <451168@nixpkgs.nixlore.dev> <451168.rc2423201359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451168#discussion_r2423399982
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
> @@ -0,0 +1,249 @@
> [...]
> +    }
> +  }
> +
> +  const checklist = {
> +    'PR targets one of the allowed branches: master, staging, staging-next.': [
> +      'master',
> +      'staging',
> +      'staging-next',

Correct - this was not implemented, yet: https://github.com/NixOS/nixpkgs-merge-bot/issues/196
