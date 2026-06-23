From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildNimPackage: enable structuredAttrs by default
Date: Tue, 23 Jun 2026 11:27:32 +0000
Message-ID: <534352.c4778691571@nixpkgs.nixlore.dev>
In-Reply-To: <534352@nixpkgs.nixlore.dev>
References: <534352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534352#issuecomment-4778691571
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is there a reason that tests only run when prefixed with t?

https://github.com/NixOS/nixpkgs/blob/32c48021e7d8bbf3c1e67c84c54c7cf20e4133a6/pkgs/by-name/ni/nim_builder/nim_builder.nim#L194

I believe this was based off how _testament_ behaved like 6 years ago. Also it was just one guy's decision to copy that in nixpkgs, since no one else maintained nim in nixpkgs at the time.

We can of course change this in a future PR.
