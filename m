From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs31: 31.1-rc1 -> 31.1
Date: Mon, 24 Aug 2026 19:13:57 +0000
Message-ID: <556042.c5400082022@nixpkgs.nixlore.dev>
In-Reply-To: <556042@nixpkgs.nixlore.dev>
References: <556042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556042#issuecomment-5400082022
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest accepting the PR as is, and tackling the rename of the top-level attrs (`emacs = emacs31;` _et al_) in a follow-up PR.

We’ll also drop Emacs 30, since we are only supporting the last stable release (with the exception of `emacs30-macport`, which is lagging behind).
