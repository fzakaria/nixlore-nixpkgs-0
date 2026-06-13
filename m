From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] konsave: 2.2.0 -> 2.3.0
Date: Sat, 13 Jun 2026 16:05:18 +0000
Message-ID: <531300.c4699044633@nixpkgs.nixlore.dev>
In-Reply-To: <531300@nixpkgs.nixlore.dev>
References: <531300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531300#issuecomment-4699044633
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but testers.testVersion does sadly not work because the program tries to read/write some files.

Tries to create profile directory in $HOME directory which is not writeable when running testVersion.

https://github.com/Prayag2/konsave/blob/abdb6d38af6be570689e147eb7697bf571a17f9e/konsave/consts.py#L18

and `const` is imported unconditionally.
