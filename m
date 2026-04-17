From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lldap: harden systemd service
Date: Fri, 17 Apr 2026 06:12:27 +0000
Message-ID: <487933.c4265843189@nixpkgs.nixlore.dev>
In-Reply-To: <487933@nixpkgs.nixlore.dev>
References: <487933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487933#issuecomment-4265843189
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@diogotcorreia Thanks for linking to the hardening issue. Just wanted to call out this comment, I don't know how valid this comment is though https://github.com/NixOS/nixpkgs/issues/377827#issuecomment-2629554793

> Keep in mind: any update of a package that adds systemcalls is changing ABI and shouldn't really make it to stable in the first place. And any update to the hardening is potentially breaking and shouldn't make it to backports.

I am testing these changes on my server just now and will report back.
