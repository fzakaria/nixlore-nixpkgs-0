From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: copilot-cli: Incorrect installation
Date: Wed, 24 Dec 2025 02:53:52 +0000
Message-ID: <471997.c3688488001@nixpkgs.nixlore.dev>
In-Reply-To: <471997@nixpkgs.nixlore.dev>
References: <471997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471997#issuecomment-3688488001
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, exactly. I didn't manage to fix that problem though... Neither of the "things to try" worked for me 😅 I also tried a bunch of other things, however, I'm not very experienced in writing Nix derivations.

Me too. Hmm, the nodejs part is tricky to solve... Maybe we have to fallback to running make with network enabled?
