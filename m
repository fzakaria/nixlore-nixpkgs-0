From: "ariariarias" <ariariarias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Obsidian: Crashes upon launch when using harper x86_64 linux
Date: Wed, 08 Jul 2026 17:47:33 +0000
Message-ID: <539153.c4917613592@nixpkgs.nixlore.dev>
In-Reply-To: <539153@nixpkgs.nixlore.dev>
References: <539153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539153#issuecomment-4917613592
X-GitHub-Login: ariariarias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I narrowed it down to an incompatibility with certain plugins. The one i found in my vault causing this was Harper, a grammar checker. That's one out of my 32 plugins, so this is likely a niche issue.

Disabling the plugin or creating a new vault, everything works fine.
