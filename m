From: "dane-io" <dane-io@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gridtracker2: map fails to render when using Electron versions > 39
Date: Wed, 19 Aug 2026 05:47:52 +0000
Message-ID: <543656.c5338058702@nixpkgs.nixlore.dev>
In-Reply-To: <543656@nixpkgs.nixlore.dev>
References: <543656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543656#issuecomment-5338058702
X-GitHub-Login: dane-io
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, forgot to update this. I was able to get this working without any changes to my Nix config and without the unsafe flag.

I ended up just running GridTracker2 with the `--use-angle=gles` option. Thanks again for the help
