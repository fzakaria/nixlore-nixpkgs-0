From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elmPackages.elm: 0.19.1 -> 0.19.2
Date: Mon, 13 Jul 2026 02:35:26 +0000
Message-ID: <541199.c4953918971@nixpkgs.nixlore.dev>
In-Reply-To: <541199@nixpkgs.nixlore.dev>
References: <541199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541199#issuecomment-4953918971
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 0.19.2 is intended to be a completely drop-in replacement for 0.19.1, I'm inclined to wait for a real breaking change before introducing the complexity of supporting multiple versions of elm side-by-side in nixpkgs.  Esp. if future versions all use GHC 9.8, I think it'll be simpler than maintaining the 9.6 and 9.8 expressions side by side.

If there are internal things (e.g. formats inside `elm-stuff/`?) that changed and do introduce incompatibilities, then it might be worth keeping both around?  I'm not aware of anything like that though.
