From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update request: zettlr 3.4.4 -> 4.1.1
Date: Thu, 05 Feb 2026 21:26:00 +0000
Message-ID: <487416.c3856306545@nixpkgs.nixlore.dev>
In-Reply-To: <487416@nixpkgs.nixlore.dev>
References: <487416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487416#issuecomment-3856306545
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> didn't know that xD also total noob on git , I just started to use nix / Linux . How do you request it for the stable packages ? I just packaged it my self for the latest version and thought I write it down here .

We usually don't allow major version updates on stable branches, see [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/c7e10647eadb53b7cf3552a53e8bb33c8248c8c3/CONTRIBUTING.md#changes-acceptable-for-releases).

But you can always pull in individual packages from unstable if you need to. Or add the derivation for version 4 locally if that works and you don't mind keeping it up to date yourself. :)

And yeah, please use one of the issue templates next time.
