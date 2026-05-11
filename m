From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qbittorrent: fix legacy default mode on declarative installs
Date: Mon, 11 May 2026 15:33:43 +0000
Message-ID: <518616.c4422176599@nixpkgs.nixlore.dev>
In-Reply-To: <518616@nixpkgs.nixlore.dev>
References: <518616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518616#issuecomment-4422176599
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah exactly, I tested it out and using a default always triggered `isDefined = true`. Similar story with the `cfg.serverConfig != { }` from before; having that line always made the module system evaluate `serverConfig`, so it always evaluated to `true`.

I'm definitely happy to go with a better-documented path, this was just all I could think of.
