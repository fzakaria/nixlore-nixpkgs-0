From: "ariariarias" <ariariarias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Obsidian: Crashes upon launch when using harper x86_64 linux
Date: Wed, 08 Jul 2026 15:55:13 +0000
Message-ID: <539153.c4916677210@nixpkgs.nixlore.dev>
In-Reply-To: <539153@nixpkgs.nixlore.dev>
References: <539153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539153#issuecomment-4916677210
X-GitHub-Login: ariariarias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also getting the same error verbatim, though it freezes forever when trying to print stack trace for some reason. X86 AMD laptop, igpu.

This occurs when building from the latest unstable commit for me, but pinning electron back to electron_40 (undoing #538084) fixes it.
