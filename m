From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.krohnkite: Remove pin to nodejs_22
Date: Wed, 04 Nov 2026 04:50:46 +0000
Message-ID: <582987.c6622865809@nixpkgs.nixlore.dev>
In-Reply-To: <582987@nixpkgs.nixlore.dev>
References: <582987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582987#issuecomment-6622865809
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ git rev-parse HEAD
c4819ca2eca7723b213c086eee13252f61dc4646
$ nix path-info --json --json-format 2 ".?rev=$(git rev-parse HEAD)"#kdePackages.krohnkite | jq '.info[].narHash'
"sha256-Tf2nUUagwS1ShxEh0O8p5Xo0VbUyQL2vNbWlcQGu/lE="
$ nix path-info --json --json-format 2 ".?rev=$(git rev-parse HEAD~1)"#kdePackages.krohnkite | jq '.info[].narHash'
"sha256-Tf2nUUagwS1ShxEh0O8p5Xo0VbUyQL2vNbWlcQGu/lE="
```
