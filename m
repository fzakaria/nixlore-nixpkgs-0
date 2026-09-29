From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: Patch to ensure compatibility with pandoc <3.8
Date: Tue, 29 Sep 2026 05:40:27 +0000
Message-ID: <557907.c5884389426@nixpkgs.nixlore.dev>
In-Reply-To: <557907@nixpkgs.nixlore.dev>
References: <557907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557907#issuecomment-5884389426
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think he just meant that you should use a conditional statement instead of lib.optionals. and it should throw error if pandoc is above 3.8. That way the maintainer will be reminded to revert the commit.
