From: "LambdaP" <LambdaP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zotero: crashes while indexing stored HTML attachments
Date: Thu, 10 Sep 2026 17:17:16 +0000
Message-ID: <561292.c5622619270@nixpkgs.nixlore.dev>
In-Reply-To: <561292@nixpkgs.nixlore.dev>
References: <561292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/561292#issuecomment-5622619270
X-GitHub-Login: LambdaP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried bringing up the topic on the Zotero forums https://forums.zotero.org/discussion/comment/518056.

Two things came up.

1) They released Zotero 10.0.2, which builds with Firefox ESR 140.15 and fixes the issue. I think the proper course of action from here is to skip https://github.com/NixOS/nixpkgs/pull/556757 and directly release 10.0.2, or to make sure that #556757 ships with Firefox ESR 140.14, since shipping with 140.15 is broken. Eventually we should still release 10.0.2 though, so it's a question of whether we want to be comprehensive in the versions we release (in which case we should release a non-broken build of 10.0.1) or if skipping a patch version is fine.

2) Their comment on my issue was that "the package should always be pinned to the ESR version in the official release". That sounds reasonable, and I suggest making this a hard rule for `nixpkgs` Zotero releases in the future.
