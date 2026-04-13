From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/anubis: No way to set challenge type
Date: Mon, 13 Apr 2026 20:46:17 +0000
Message-ID: <509630.c4239519376@nixpkgs.nixlore.dev>
In-Reply-To: <509630@nixpkgs.nixlore.dev>
References: <509630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509630#issuecomment-4239519376
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh no, I mean making the type exposed as an option independently. Some way to just indicate, without needing to make other changes, that I'd prefer the non-js challenge.

Right now, at least to me, it wasn't clear how to get from "I want to use that challenge" to "I am now using that challenge" - The way to change it is buried inside `.policy`/`.botPolicy` and Anubis's own documentation didn't lead me in the direction of thinking that this was where that went, and the comments as seen on nixos.org don't give any hint in that regard either. Even just giving an example in the comment under the option in the search would probably be enough, but a string input just asking for it would be fantastic.

I hope what I'm saying makes sense.
