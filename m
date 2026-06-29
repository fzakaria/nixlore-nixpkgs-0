From: "quickdudley" <quickdudley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logseq: Refusing to evaluate with Electron version 39.8.10 is EOL
Date: Mon, 29 Jun 2026 22:00:35 +0000
Message-ID: <528213.c4837566629@nixpkgs.nixlore.dev>
In-Reply-To: <528213@nixpkgs.nixlore.dev>
References: <528213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528213#issuecomment-4837566629
X-GitHub-Login: quickdudley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have changed the `logseq` in my `home.packages` to `(logseq.override { electron_39 = electron; })` and haven't noticed any problems with it, though I wasn't using any plugins.
