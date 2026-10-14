From: "code-asher" <code-asher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-server: 4.134.0 -> 4.140.0
Date: Wed, 14 Oct 2026 21:23:35 +0000
Message-ID: <570037.c6178815368@nixpkgs.nixlore.dev>
In-Reply-To: <570037@nixpkgs.nixlore.dev>
References: <570037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570037#issuecomment-6178815368
X-GitHub-Login: code-asher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah that might be it it then lol

```
$ nix-store -q --size "$(nix-build -A code-server.npmDeps)" | numfmt --to si
8.2G
```
