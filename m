From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/bot: migrate nixpkgs-merge-bot to GHA
Date: Sat, 11 Oct 2025 23:06:11 +0000
Message-ID: <451168.rc2423201359@nixpkgs.nixlore.dev>
In-Reply-To: <451168.patch.89ace76ff11e@nixpkgs.nixlore.dev>
References: <451168@nixpkgs.nixlore.dev> <451168.patch.89ace76ff11e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451168#discussion_r2423201359
X-GitHub-Login: emilazy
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

Huh. Does the merge bot not let people merge backports? That seems like it would be a great extension, I suppose…
