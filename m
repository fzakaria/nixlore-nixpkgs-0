From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: make package more configurable
Date: Mon, 24 Aug 2026 10:24:55 +0000
Message-ID: <553430.c5393915358@nixpkgs.nixlore.dev>
In-Reply-To: <553430@nixpkgs.nixlore.dev>
References: <553430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553430#issuecomment-5393915358
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes

- these options will benefit most `finix` users because most `finix` users don't run either `elogin` or `eudev`. `finix` will take advantage of these new options to configure `pipewire` depending on what the system is running... which means every example above will get used
- @unhighghlow will benefit as they are running a system `nix` based system without either `eudev` or `elogind`
- a void linux user who runs `nix` as their package manager without `elogind` or `eudev` has asked me how to remove dependencies like this from their system, `pipewire` specifically came up so this user would run this

all of the scenarios outlined above i have been asked for, all will be exercised.
