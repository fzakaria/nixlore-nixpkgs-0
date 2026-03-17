From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-copilot-cli: 1.0.4 update broke the app entirely
Date: Tue, 17 Mar 2026 23:08:04 +0000
Message-ID: <500198.c4078549133@nixpkgs.nixlore.dev>
In-Reply-To: <500198@nixpkgs.nixlore.dev>
References: <500198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500198#issuecomment-4078549133
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@x10an14](https://github.com/x10an14), yep, because it looks like the issue is not in the flags, but in the `wrapProgram` usage.

Nope, I tried with and without wrapping, both with `makeBinaryWrapper` & with `makeWrapper`, with [just my wrapping](https://github.com/NixOS/nixpkgs/issues/500198#issuecomment-4075139038), with both, and with none.
I don't think this has to do with any NixOS wrapping, but I could've made a mistake - I don't know this for sure.
