From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice-stable: NoSuchElementException
Date: Mon, 31 Aug 2026 20:50:27 +0000
Message-ID: <557751.c5484382481@nixpkgs.nixlore.dev>
In-Reply-To: <557751@nixpkgs.nixlore.dev>
References: <557751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557751#issuecomment-5484382481
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would say that reporting «can't start LibreOffice» to the package repository _is_ a reasonable thing to suggest! And your report (and further debugging) does meet expectations for a generally competent user but not experienced enough with Nix to be a maintainer.

Now, messing up the environment variables to point to the store in a way that re-login does not fix it but reboot does, there I do suspect some advice by Claude, it is not trivial to do this on your own and not notice. Well, I guess you could manage to inject this variable into your login manager process? And also this is one of the many things that make me ask about behaviour under a freshly created test user account.

As you might notice, I did optimise for maximal coverage given minimal effort… Well, I did not remember about weston with X11 backend, and it is good to know about it anyway.
