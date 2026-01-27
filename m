From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bentopdf: init at 1.11.2, nixos/bentopdf: init, nixosTests.bentopdf: init
Date: Tue, 27 Jan 2026 10:26:12 +0000
Message-ID: <484169.r3710318679@nixpkgs.nixlore.dev>
In-Reply-To: <484169@nixpkgs.nixlore.dev>
References: <484169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484169#pullrequestreview-3710318679
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I prefer the module on this PR compared to the previous one; I don't think it makes sense to force a host/port/wtv here, since this is just a static site, and the module you wrote still allows for that if needed.

However, I don't want to give an approval yet because I want to give a chance to @charludo to improve their PR instead, since they opened it first.
@charludo if you want to close your PR in favor of this one, that's also a valid option, let us know if that's the case.
