From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: allow extraMakeFlags to have arguments with spaces
Date: Tue, 21 Jul 2026 14:25:29 +0000
Message-ID: <431961.c5035234990@nixpkgs.nixlore.dev>
In-Reply-To: <431961@nixpkgs.nixlore.dev>
References: <431961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431961#issuecomment-5035234990
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently it's possible to append options to the shell array like #473637
```nix
extraMakeFlags = [
  "KCFLAGS+=-march=znver3"
  "KCFLAGS+=-mtune=znver3"
  "KCPPFLAGS+=-march=znver3"
  "KCPPFLAGS+=-mtune=znver3"
];
```
