From: "c4patino" <c4patino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 0.4.26 -> 0.5.6
Date: Mon, 18 Aug 2025 19:09:51 +0000
Message-ID: <434199.c3198084840@nixpkgs.nixlore.dev>
In-Reply-To: <434199@nixpkgs.nixlore.dev>
References: <434199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434199#issuecomment-3198084840
X-GitHub-Login: c4patino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't this trigger a rebuild for x86_64-linux and x86_64-darwin?

> I usually do this for every target system with:
>
> ```
> nix-build -A opencode.node_modules --system <system>
> ```
>
> We expect that when a standardized build method for bun modules is implemented (see #376299), the per-system hash updates can be automated and manual edits will no longer be required.

Also, are you on a darwin system? I've been unable to get rebuilds for darwin-based packages to work on my machine. Its why the `teamviewer` package has no darwin support at the moment, unable to get it to work and even if I did, unable to update hashes.
