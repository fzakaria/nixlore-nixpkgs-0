From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mattermost-desktop: 6.2.2 -> 6.3.0
Date: Wed, 16 Sep 2026 10:57:44 +0000
Message-ID: <552245.c5696350236@nixpkgs.nixlore.dev>
In-Reply-To: <552245@nixpkgs.nixlore.dev>
References: <552245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552245#issuecomment-5696350236
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I propose to backport this and [the follow-up fix](https://github.com/NixOS/nixpkgs/pull/553674) to 26.05 since its current version 6.2.2 still depends on electron 41 which [has recently been marked as EoL](https://github.com/NixOS/nixpkgs/issues/555100).
