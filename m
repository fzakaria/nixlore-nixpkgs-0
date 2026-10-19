From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: show deprecated --keep-vm-state warning to users
Date: Mon, 19 Oct 2026 01:20:20 +0000
Message-ID: <575330.c6257630469@nixpkgs.nixlore.dev>
In-Reply-To: <575330@nixpkgs.nixlore.dev>
References: <575330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575330#issuecomment-6257630469
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 I failed to parse what you are saying here:

> Gives us a reasonbly highlighted warning still given what it takes to get deprecation warnings from Python.

---

If we don't want a user seeing a warning (why?), we can just drop it, but I assume(d) there was a reason why we did add the (ineffective) DeprecationWarning. Presumably: to direct users to the new option name.
