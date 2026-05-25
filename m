From: "isker" <isker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amp-cli: fix build on darwin
Date: Mon, 25 May 2026 13:19:58 +0000
Message-ID: <523458.c4534587179@nixpkgs.nixlore.dev>
In-Reply-To: <523458@nixpkgs.nixlore.dev>
References: <523458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523458#issuecomment-4534587179
X-GitHub-Login: isker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe hydra has a stricter sandbox than we do in practice on our darwin machines

I don’t think hydra builds closed source/unfree packages. If you never tested your previous PR on darwin, nothing else tested it either.

> We try and make things point back into nix managed libraries. I don't know enough about darwin, but I think for darwin for some things we have to used the system shared libraries.

No, I get that, I mean why does bun use this custom postPhase instead of postInstall.
