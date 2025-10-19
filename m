From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: allow spaces in pathsToLink
Date: Sun, 19 Oct 2025 05:53:06 +0000
Message-ID: <451871.c3419239580@nixpkgs.nixlore.dev>
In-Reply-To: <451871@nixpkgs.nixlore.dev>
References: <451871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451871#issuecomment-3419239580
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> finalAttrs would fix it, but not sure if runCommand supports that.

The fundamental fix would be `__structuredAttrs = true`, but the diff is much larger. I implemented both `finalAttrs` and `__structuredAttrs = true` in the following PRs:
- #432957
- #434815
