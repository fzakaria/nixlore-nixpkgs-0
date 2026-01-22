From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: directory structure for package sets
Date: Thu, 22 Jan 2026 07:56:59 +0000
Message-ID: <482537.c3783039980@nixpkgs.nixlore.dev>
In-Reply-To: <482537@nixpkgs.nixlore.dev>
References: <482537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482537#issuecomment-3783039980
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was about to write one, but i don't think we can do that with versioned package sets like `python3*Packages`.
Each package set can implement their own by-name like calling structure like I did for `fishPackages` and `nushellPackages` in #482543.
