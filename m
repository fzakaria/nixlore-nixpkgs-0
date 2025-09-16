From: "dairyisscary" <dairyisscary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: 8.7.0 -> 8.10.0
Date: Tue, 16 Sep 2025 16:47:41 +0000
Message-ID: <442196.c3299576300@nixpkgs.nixlore.dev>
In-Reply-To: <442196@nixpkgs.nixlore.dev>
References: <442196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442196#issuecomment-3299576300
X-GitHub-Login: dairyisscary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you test your changes against #439761, because current calibre is unhappy about the piper-tts bump.

Oh brilliant, @mweinelt! It seems the latest nixpkgs' version of `espeak-ng` works without the override I previously had. Maybe those patches applied there?

And yes, I wasn't able to build `calibre` on master or this branch _without_ switching the `buildInputs` order of `piper-tts`. It appears patchshebangs was picking up the wrong python interpreter (from `piper-tts` instead of the desired `calibre` python package).
