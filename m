From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mautrix-{gmessages,meta,signal,slack,whatsapp}: remove olm in favor of goolm
Date: Wed, 17 Sep 2025 09:04:44 +0000
Message-ID: <443522.r3233435969@nixpkgs.nixlore.dev>
In-Reply-To: <443522@nixpkgs.nixlore.dev>
References: <443522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443522#pullrequestreview-3233435969
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

>  It made sense to keep olm around, but tbe deprecation was over a year ago.

honestly, with that reasoning we could just kill all reverse-dependencies of libolm :shrug: 

As long as upstream considers this experimental (I think it even had nasty bugs in between - which is no surprise with experimental software) I'm very strongly against this.

Given that @sumnerevans who (does or used to? not sure) work for Beeper gave a :-1: seems to confirm my reservations.
