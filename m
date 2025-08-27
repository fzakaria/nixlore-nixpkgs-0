From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: replace `fetchFromSavannah` with mirror; adjust build
Date: Wed, 27 Aug 2025 21:41:39 +0000
Message-ID: <436020.c3229835045@nixpkgs.nixlore.dev>
In-Reply-To: <436020@nixpkgs.nixlore.dev>
References: <436020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436020#issuecomment-3229835045
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to highlight that emacs-overlay is not just a random popular downstream project.  It is created by one Nixpkgs Emacs maintainer (adisbladis), maintained by some Nixpkgs Emacs maintainers (adisbladis and myself) and used by many Nix Emacs users.  It is an important piece of Nix Emacs.  Since there are same maintainers of both parts, I think we can, should and will do better in coordinating Emacs changes.

---

> Is there any way to note down in the derivation itself or close by -- so that a reviewer on the PR would see -- that this parameter is overridden there? That seems like a cheap way of making it easier to not break these projects.

It is not that cheap.  emacs-overlay tightly couples with Emacs ecosystem in Nixpkgs, including not only `emacs` itself, but also Emacs lisp package set infra.

The good news is that CI will request Emacs team for review for almost every Emacs-related PR.
