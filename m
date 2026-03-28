From: "mayersj1" <mayersj1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailutils: revert use of nss_wrapper for tests
Date: Sat, 28 Mar 2026 14:46:06 +0000
Message-ID: <503376.c4148197548@nixpkgs.nixlore.dev>
In-Reply-To: <503376@nixpkgs.nixlore.dev>
References: <503376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503376#issuecomment-4148197548
X-GitHub-Login: mayersj1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

okay, so it appears that emacs pulls in mailutils, which isn't in nixpkgs-unstable yet.  Nothing to do with the nix version so it seems.
