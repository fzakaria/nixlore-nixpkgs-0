From: "Whovian9369" <Whovian9369@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: balatro
Date: Fri, 05 Jun 2026 22:21:31 +0000
Message-ID: <527857.c4636031530@nixpkgs.nixlore.dev>
In-Reply-To: <527857@nixpkgs.nixlore.dev>
References: <527857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527857#issuecomment-4636031530
X-GitHub-Login: Whovian9369
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Feels weird for this bug to be filed now when it's been in nixpkgs for like 6 months.

I agree, and am just as confused as you are about it. 

> Did something change that's causing an issue?  Are you trying to use it without setting `src` and nobody's done that before?

That might be it actually, yes. Since I have the Steam version, I added the `exe` to the Store and tried to directly build the package without overrides, causing this.
