From: "moy" <moy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gccgo: fails to build in 26.05
Date: Mon, 29 Jun 2026 09:40:50 +0000
Message-ID: <535606.c4831046248@nixpkgs.nixlore.dev>
In-Reply-To: <535606@nixpkgs.nixlore.dev>
References: <535606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535606#issuecomment-4831046248
X-GitHub-Login: moy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Build failure issue template would've included a section for you to look for & link a failing Hydra build

Oops, sorry I missed this one in the list of template. Thanks for the pointer.

> I can also personally confirm that gccgo builds fine on powerpc64-linux. I don't see any need for the package to be removed [...]

Absolutely, I didn't think of other platforms (NixOS noob + brain melted by heatwave here ;-) ) but clearly if it builds somewhere, it shouldn't be removed. At worse it could be tagged as not supported where it doesn't build I guess. But hopefully it can be fixed and there'd be no point discussing what to do if it doesn't get fixed :-).
