From: "Dvd-Znf" <Dvd-Znf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages.colorize: init at 1.1.0
Date: Tue, 16 Dec 2025 01:59:21 +0000
Message-ID: <471186.c3658373228@nixpkgs.nixlore.dev>
In-Reply-To: <471186@nixpkgs.nixlore.dev>
References: <471186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471186#issuecomment-3658373228
X-GitHub-Login: Dvd-Znf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i might not understand something but i don't think bumping other packages is necessary...

i was trying to follow the steps in https://nixos.org/manual/nixpkgs/stable/#adding-a-gem-to-the-default-gemset
which involves running `maintainers/scripts/update-ruby-packages`

to make sure, i've also checked for other PRs and saw this exact conversation happen before here: https://github.com/NixOS/nixpkgs/pull/398808

but yea, idk any better either, it really does seem silly
a few packages will fail to build rn because of all the bumps
