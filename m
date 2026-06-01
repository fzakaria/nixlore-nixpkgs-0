From: "rcambrj" <rcambrj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: /dev/root is not available with systemd stage 1
Date: Mon, 01 Jun 2026 09:32:23 +0000
Message-ID: <526285.c4591300186@nixpkgs.nixlore.dev>
In-Reply-To: <526285@nixpkgs.nixlore.dev>
References: <526285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526285#issuecomment-4591300186
X-GitHub-Login: rcambrj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NotAShelf thanks for amending the migration docs. What do you think about an assertion on `fileSystems.*.device != /dev/root` when the stage 1 init is set to systemd? I would also encourage an override, for those who know what they're doing. I don't know how widespread it is to use `/dev/root`, I just know that I was quite lucky that I had physical access to the machine which suffered this first.
