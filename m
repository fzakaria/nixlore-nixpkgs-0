From: "mrjbq7" <mrjbq7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factor-lang: 0.101 -> 0.102; Switch to pcre2; mark old versions for removal
Date: Thu, 22 Oct 2026 15:32:40 +0000
Message-ID: <573955.c6344641558@nixpkgs.nixlore.dev>
In-Reply-To: <573955@nixpkgs.nixlore.dev>
References: <573955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573955#issuecomment-6344641558
X-GitHub-Login: mrjbq7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So you can't write anything at run-time to a place that is reliably readable from run-to-run?

Edit: it sounds like the primary motivation is shared staging images across multiple users.

Edit 2: I guess my other reaction is that this is to make ``deploy`` faster, which is I think one of the less-used parts of Factor. I realize its useful for distributing your code to someone in binary form, but so far it seems more common for people to share source code.
