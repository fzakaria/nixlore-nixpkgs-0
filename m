From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclPackages.tkdnd: init at 2.9.5
Date: Sat, 09 May 2026 07:06:58 +0000
Message-ID: <518225.r4257148374@nixpkgs.nixlore.dev>
In-Reply-To: <518225@nixpkgs.nixlore.dev>
References: <518225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518225#pullrequestreview-4257148374
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like [the suggested build tool is cmake](https://github.com/petasis/tkdnd/blob/master/README.md#build-with-cmake-the-suggested-way). Can we use it?

Also can we run the tests or at least use [tclRequiresCheck](https://nixos.org/manual/nixpkgs/unstable/#using-tclrequirescheck)?
