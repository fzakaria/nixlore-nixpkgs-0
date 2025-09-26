From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openjdk25: init at 25+36
Date: Fri, 26 Sep 2025 15:24:04 +0000
Message-ID: <446346.c3339164221@nixpkgs.nixlore.dev>
In-Reply-To: <446346@nixpkgs.nixlore.dev>
References: <446346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446346#issuecomment-3339164221
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > There is also the nixpkgs-vet issue.
> 
> This is because this PR adds a new top-level attribute to all-packages.nix, but I don't see how we can avoid that without restructuring how JDKs are built in nixpkgs.

@emilazy shared some tips with me that I used on the Zulu25 PR that might work here, see: https://github.com/NixOS/nixpkgs/pull/443517#issuecomment-3304438217

This is the change that I made to fix it: https://github.com/NixOS/nixpkgs/compare/f65e6c648d89794fc801d95280355dcca779f990..a0234222be9339562870af5e02c1c0adc9529ade
