From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] checkPhaseThreadLimitHook: rename from openmpCheckPhaseHook, set more thread env vars
Date: Thu, 09 Jul 2026 09:11:05 +0000
Message-ID: <539853.rc3550346659@nixpkgs.nixlore.dev>
In-Reply-To: <539853@nixpkgs.nixlore.dev>
References: <539853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539853#discussion_r3550346659
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/check-thread-limit-hook.section.md b/doc/hooks/check-thread-limit-hook.section.md
> @@ -0,0 +1,20 @@
> +# checkThreadLimitHook {#setup-hook-check-thread-limit}

This name suggests that the hook checks the thread limit of the build system when it runs - not that it limits the number of threads when it runs :). How about `threadLimitHook`? This doesn't have to be explicitly declared as a hook that belongs only to check phases.
