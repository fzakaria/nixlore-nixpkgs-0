From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xkcd-font: use installFonts hook
Date: Wed, 01 Apr 2026 15:05:14 +0000
Message-ID: <505701.c4170745730@nixpkgs.nixlore.dev>
In-Reply-To: <505701@nixpkgs.nixlore.dev>
References: <505701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505701#issuecomment-4170745730
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at https://github.com/ipython/xkcd-font/issues/31 and https://github.com/KnotUntied/scoop-fonts/issues/1, `xkcd-Regular.otf` seems to be the correct one (and not `xkcd.otf` as it was before)
I removed `xkcd.otf` through `preInstall` then

Also noticed that there was a `.woff` file in the repo, I added `outputs = [ "webfont" ]` to add it to the outputs
But as mentionned in https://github.com/NixOS/nixpkgs/pull/505696, I'm not sure if it's working or not
