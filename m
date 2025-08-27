From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: replace `fetchFromSavannah` with mirror; adjust build
Date: Wed, 27 Aug 2025 21:12:02 +0000
Message-ID: <436020.c3229756392@nixpkgs.nixlore.dev>
In-Reply-To: <436020@nixpkgs.nixlore.dev>
References: <436020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436020#issuecomment-3229756392
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll definitely pay closer attention to non-package parts of the interface like `srcRepo` in the future.

With regard to things being in `nix-community`, a large section of even highly-active users don't know about them. (Me 😬).

Is there any way to note down _in the derivation itself_ or close by -- so that a reviewer on the PR would see -- that this parameter is overridden there? That seems like a cheap way of making it easier to not break these projects.

Being human, I know that "just know about it" never works.
