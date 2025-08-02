From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lisp-modules: set lisp attrs in passthru
Date: Sat, 02 Aug 2025 22:51:47 +0000
Message-ID: <429897.c3146808310@nixpkgs.nixlore.dev>
In-Reply-To: <429897@nixpkgs.nixlore.dev>
References: <429897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429897#issuecomment-3146808310
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm just trying to figure out how to not remove wrapLisp after all - keeps old code working.

As a general principle, how would you like to write the new code, and would it be harder to write wrapLisp in some way using the new lispPassthru we want to have? (Ideally it would not need to be touched afterwards and can be deprecated soon and eventually removed after the proper number of release cycles)
