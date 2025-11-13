From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs30-small: init at 30.2
Date: Thu, 13 Nov 2025 16:50:03 +0000
Message-ID: <460970.c3528748221@nixpkgs.nixlore.dev>
In-Reply-To: <460970@nixpkgs.nixlore.dev>
References: <460970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460970#issuecomment-3528748221
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On the other hand, something like [purcell/setup-emacs](https://github.com/purcell/setup-emacs) might benefit from having a lighter-weight target to deploy.

That is actually based on https://github.com/purcell/nix-emacs-ci/, and all of the Emacs versions provided there are built directly from the Nix expressions in that repo, so whatever Nixpkgs does is largely irrelevant to me. Currently none of those versions come with pre-built native-compiled libraries, so they're already quite small.
