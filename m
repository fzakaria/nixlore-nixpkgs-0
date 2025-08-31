From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] mado: init at 0.3.0
Date: Sun, 31 Aug 2025 18:52:39 +0000
Message-ID: <438541.c3240341794@nixpkgs.nixlore.dev>
In-Reply-To: <438541@nixpkgs.nixlore.dev>
References: <438541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438541#issuecomment-3240341794
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. 2 more points:
- you should probably try to build from source, even if the [upstream flake doesn't](https://github.com/akiomik/mado/blob/859ab97959fd8491c8b674e0858bf136a0a9c1b5/flake.nix). See [the proper docs for that](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md). Let me know if you need help with that.
- everything should be squashed into 2 commits (in that order)
  - `maintainers: add jasonxue1`
  - `mado: init at 0.3.0`
