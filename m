From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_pulumi:_3.253.0_=E2=86=92_3.255.0?=
Date: Wed, 29 Jul 2026 14:16:37 +0000
Message-ID: <547072.c5118977864@nixpkgs.nixlore.dev>
In-Reply-To: <547072@nixpkgs.nixlore.dev>
References: <547072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547072#issuecomment-5118977864
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the bot doesn't set `by: package-maintainer` because I'm not in `meta.maintainers` for all the Pulumi SDKs which inherit `src`/`version` and need their `vendorHash` updated.

@untio11, do you also think it would make sense to register a Pulumi team (see `maintainers/team-list.nix`) and make it the maintainer of those derivations?
