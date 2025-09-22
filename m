From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beets: reflink not working
Date: Mon, 22 Sep 2025 12:21:54 +0000
Message-ID: <437308.c3318673254@nixpkgs.nixlore.dev>
In-Reply-To: <437308@nixpkgs.nixlore.dev>
References: <437308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437308#issuecomment-3318673254
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm this is an interesting usecase that demonstrates a limit of our Nix API. maintainers (@aszlig, @lovesegfault, @montchr, @pjones ) maybe we should add a pseudo plugin `reflink` that will handle this optional dependency? If that won't work out we can add that `reflink` dependency unconditionally.
