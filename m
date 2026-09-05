From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm_12: init at 12.3.4
Date: Sat, 05 Sep 2026 00:07:50 +0000
Message-ID: <547612.r5118731260@nixpkgs.nixlore.dev>
In-Reply-To: <547612@nixpkgs.nixlore.dev>
References: <547612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547612#pullrequestreview-5118731260
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you please add a test? For example duplicating `pkgs/tests/pnpm/pnpm_11_v4` and upgrading it to use pnpm 12 would be nice.

I wanted to say that with a new pnpm version we should only allow the latest `fetcherVersion`, but it's already done. The error message however needs a small correction, currently it says "[...] no longer supported for `pnpm_11`", we could add something like "or newer" at the end or put the current attribute name in the message.
