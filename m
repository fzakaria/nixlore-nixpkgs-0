From: "w-lfchen" <w-lfchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obsidian: startup and indexing error with `electron` >=44.11.5 and >=45.4.0.
Date: Sun, 29 Nov 2026 12:40:46 +0000
Message-ID: <594743.c7255985411@nixpkgs.nixlore.dev>
In-Reply-To: <594743@nixpkgs.nixlore.dev>
References: <594743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594743#issuecomment-7255985411
X-GitHub-Login: w-lfchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i was able to reproduce the issue, thank you for reporting it!
the best fix we can do in nixpkgs currently is downgrading to electron 43, though that will be eol in about a month. i'm still in favour of it, in hopes of electron 44 and 45 getting fixed until 43 reaches eol.
i will open a pr shortly.
