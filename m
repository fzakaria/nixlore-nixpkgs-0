From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: resolve pypi.org and related redirects
Date: Sun, 24 May 2026 11:56:19 +0000
Message-ID: <523187.r4352416304@nixpkgs.nixlore.dev>
In-Reply-To: <523187@nixpkgs.nixlore.dev>
References: <523187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523187#pullrequestreview-4352416304
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Verified with:
```sh
curl https://patch-diff.githubusercontent.com/raw/NixOS/nixpkgs/pull/523187.patch \
   | grep "+.*homepage =" \
   | grep -Po "https://[^\"]+" \
   | xargs -i sh -c 'curl -I {}'
```

Reviewed-by: Sigmanificient <Sigmanificient@users.noreply.github.com>
