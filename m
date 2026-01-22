From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libheif: backport fix for CVE-2025-68431, finalAttrs
Date: Thu, 22 Jan 2026 08:13:11 +0000
Message-ID: <482461.c3783093409@nixpkgs.nixlore.dev>
In-Reply-To: <482461@nixpkgs.nixlore.dev>
References: <482461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482461#issuecomment-3783093409
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would probably be better if I targeted both due to 1.21 support being quite off.

Then we merge this for both branches.

> Also what are the exact criteria for split vs squashed commits? I thought we generally squashed simple changes to a single package together to save on commit count?

They are defined in the [Commit Conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions). Namely, the `finalAttrs` change counts as a separate logical unit to the patch, and thus should be separated. Nixpkgs has no policy regarding saving on commit count.
