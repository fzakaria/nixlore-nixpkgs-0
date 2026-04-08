From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Wed, 08 Apr 2026 08:55:25 +0000
Message-ID: <506150.r4073893793@nixpkgs.nixlore.dev>
In-Reply-To: <506150@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#pullrequestreview-4073893793
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yzhou216, thanks for spotting all those things! With your help, I feel I'm gradually becoming better at writing cleaner Nix code.

I wish there were advanced Nix linters like `clippy` or `clang-tidy`, as it would be a good addition to having an experienced pair of eyes like yours, since some of the principles (e.g., narrowing the scope of let bindings) can be defined formally and checked algorithmically.
