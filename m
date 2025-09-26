From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: stremio
Date: Fri, 26 Sep 2025 21:00:23 +0000
Message-ID: <437992.c3340509594@nixpkgs.nixlore.dev>
In-Reply-To: <437992@nixpkgs.nixlore.dev>
References: <437992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437992#issuecomment-3340509594
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried packaging the latest master of stremio-linux-shell which was a rewrite again, but using webkit2 this time. However the app just doesn't seem to work. I documented what I tried and my WIP derivation here: https://github.com/Stremio/stremio-linux-shell/issues/19

Any ideas here? The package from nuko, while it does work, is a little buggy for me, clipboard doesn't work, app randomly freezes, etc, not at the fault of them but likely at the app.

Latest master of that repo won't work, the bumped gtk4 ver and it's not in nixpkgs yet, see https://github.com/NixOS/nixpkgs/pull/444650

Let me know if anyone gets anywhere with this :D
