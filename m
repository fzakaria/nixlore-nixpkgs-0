From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elmPackages.elm: 0.19.1 -> 0.19.2
Date: Mon, 20 Jul 2026 11:33:22 +0000
Message-ID: <541199.c5021762549@nixpkgs.nixlore.dev>
In-Reply-To: <541199@nixpkgs.nixlore.dev>
References: <541199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541199#issuecomment-5021762549
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main downside would be that working on a switch means switching nixpkgs version. Doable but might be annoying in some scenarios. But if most people agree we can just bump elm dependecy in one go I would be ok with that. The only thing we need to stay on top of is internal consistency of tools we provide. I think likely that will even mean deprecating some tools we currently package.
