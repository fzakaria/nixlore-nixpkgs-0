From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/bot: allow maintainers to merge backports
Date: Sat, 01 Nov 2025 23:30:07 +0000
Message-ID: <451324.c3476958723@nixpkgs.nixlore.dev>
In-Reply-To: <451324@nixpkgs.nixlore.dev>
References: <451324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451324#issuecomment-3476958723
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at:

> Sounds good to me. Ideally we could have a different github app token that is only used for backports so that we can those pull requests apart from other pull requests that might created in the future.
> -- https://github.com/NixOS/nixpkgs-merge-bot/issues/196#issuecomment-3020375664

@Mic92 was _also_ working on the assumption that it is better to explicitly limit this scope to just backports.

On reflection, I agree we should check that `head_ref` matches `backport-*`. One less thing to have in the back of our minds when reviewing future changes.
