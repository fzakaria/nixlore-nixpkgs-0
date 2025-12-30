From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] carapace: 1.5.5 -> 1.5.7
Date: Tue, 30 Dec 2025 18:53:10 +0000
Message-ID: <470187.c3700179501@nixpkgs.nixlore.dev>
In-Reply-To: <470187@nixpkgs.nixlore.dev>
References: <470187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470187#issuecomment-3700179501
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 What went wrong? I used this command to test it (from r-ryantm description)
```
nix-build -A carapace https://github.com/r-ryantm/nixpkgs/archive/c8dbccc792568e258625d44bb086492c9971d428.tar.gz
```
And it seemed to work properly, giving completion for zsh as expected.
I'd like to know more on why this caused an issue, to avoid repeating it
