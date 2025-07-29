From: "AdrienLemaire" <AdrienLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: 1.103.0 -> 1.104.1
Date: Tue, 29 Jul 2025 07:46:38 +0000
Message-ID: <429198.r3066020676@nixpkgs.nixlore.dev>
In-Reply-To: <429198@nixpkgs.nixlore.dev>
References: <429198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429198#pullrequestreview-3066020676
X-GitHub-Login: AdrienLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Here's what I did:

```console
$ git remote add r-ryantm https://github.com/r-ryantm/nixpkgs.git
$ git switch --create auto-update/n8n r-ryantm/auto-update/n8n
$ NIXPKGS_ALLOW_UNFREE=1 nix-build -A n8n
$ ./result/bin/n8n
```

The app looked fine.
@gepbird please let me know if my procedure is fine or if I should exclusively use nixpkgs-review for this.

Reviewed-by: AdrienLemaire <AdrienLemaire@users.noreply.github.com>
