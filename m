From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.kernel.configfile: use writeText instead of passAsFile
Date: Thu, 12 Mar 2026 16:13:41 +0000
Message-ID: <498931.c4048035730@nixpkgs.nixlore.dev>
In-Reply-To: <498931@nixpkgs.nixlore.dev>
References: <498931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498931#issuecomment-4048035730
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `__structuredAttrs` enabled `passAsFile` does not work (the `<var>Path` variable/file are not available), nor should this be needed since even long variables are now available automatically via the `.attrs.sh` file.

What would be the advantage of targeting `staging-nixos` instead? (I didn't even know that one existed).
Currently I have a number of `passAsFile` related PRs targeting staging, it would be convenient to keep their combined effects together on the same targeted branch.
