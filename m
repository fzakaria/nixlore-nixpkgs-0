From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] checkPhaseThreadLimitHook: rename from openmpCheckPhaseHook, set more thread env vars
Date: Thu, 09 Jul 2026 09:22:04 +0000
Message-ID: <539853.rc3550416166@nixpkgs.nixlore.dev>
In-Reply-To: <539853.rc3550346659@nixpkgs.nixlore.dev>
References: <539853@nixpkgs.nixlore.dev> <539853.rc3550346659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539853#discussion_r3550416166
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/check-thread-limit-hook.section.md b/doc/hooks/check-thread-limit-hook.section.md
> @@ -0,0 +1,20 @@
> +# checkThreadLimitHook {#setup-hook-check-thread-limit}

It does very specifically only run preCheck/preInstallCheck, so it will hardly affect anything else.

`checkPhaseThreadLimitHook`
