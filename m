From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] elmPackages: migrate easily doable packages from internal nodePackages
Date: Sat, 15 Nov 2025 07:58:41 +0000
Message-ID: <461751.c3536180714@nixpkgs.nixlore.dev>
In-Reply-To: <461751@nixpkgs.nixlore.dev>
References: <461751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461751#issuecomment-3536180714
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can at least deprecate `create-elm-app`. It's getting annoyingly dated and I don't know anyone using it.

elm-pages were added by someone but I believe it also got essentially broken during updates (it builds but doesn't quite work). I believe @domenkozar used to care about it. I tried to fix it myself in a past but it was a huge pain. It's probably doable but it's also insane. I vote for removing it. If someone wants it it will be easier to start over anyway.
