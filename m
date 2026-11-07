From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave, brave-origin: re-add
Date: Sat, 07 Nov 2026 15:48:02 +0000
Message-ID: <584534.c6709290986@nixpkgs.nixlore.dev>
In-Reply-To: <584534@nixpkgs.nixlore.dev>
References: <584534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584534#issuecomment-6709290986
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would suggest naming this package `brave-bin` and `brave-origin-bin`

Why is that? AFAIK the `-bin` suffix is usually only to disambiguate when there are multiple variants of the package. If it's just one, then `meta.sourceProvenance` is supposed to be the source of truth.

---

EDIT: thanks @Artturin for the link

> A `-bin` version is only available if a source-based version already exists

Seems like I was right on the money. Pre-emptively moving to `-bin` if a source package is about to be merged is also not a good idea.
