From: "mvillafuertem" <mvillafuertem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zulu17: 17.0.12 -> 17.0.18
Date: Tue, 17 Mar 2026 14:50:31 +0000
Message-ID: <500710.c4075561448@nixpkgs.nixlore.dev>
In-Reply-To: <500710@nixpkgs.nixlore.dev>
References: <500710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500710#issuecomment-4075561448
X-GitHub-Login: mvillafuertem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the correct command was 

```bash
nix-prefetch-url https://cdn.azul.com/zulu/bin/zulu17.64.17-ca-jdk17.0.18-macosx_aarch64.tar.gz | xargs nix hash to-sri --type sha256
```
