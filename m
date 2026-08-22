From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchmtn: enable strictDeps, enable structuredAttrs
Date: Sat, 22 Aug 2026 22:55:30 +0000
Message-ID: <552756.c5383031989@nixpkgs.nixlore.dev>
In-Reply-To: <552756@nixpkgs.nixlore.dev>
References: <552756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552756#issuecomment-5383031989
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I said in #545610 I object to dropping Monotone and to some claims about it, but `fetchmtn` was added when it was used in-tree, and it is fine to drop it now, I think.

`fetchmtn` as-is needs a publically readable network server of Monotone protocol, which is hosting something that is not Monotone (for bootstrapping reasons). I am not sure if there is one, and whether it is wise to create a new one (it's C++ etc.) without having some experience of Monotone development.

#555532
