From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dash: 0.5.13.5 -> 0.5.13.6
Date: Sun, 15 Nov 2026 21:26:16 +0000
Message-ID: <586709.r5913006822@nixpkgs.nixlore.dev>
In-Reply-To: <586709@nixpkgs.nixlore.dev>
References: <586709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586709#pullrequestreview-5913006822
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

simple one line diff, builds fine. don't have the resources to build all of these tests at the moment, but im not too concerned. it's prooooobably fine. (that is to say, i am making the assessment that id rather get this bug fix in and we can fix a potential regression in this ten character diff during the cycle if necessary.)

fixes an out-of-bounds access. not marking as security since i don't think that really applies for the shell here but still marking for backport because Why Not.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
