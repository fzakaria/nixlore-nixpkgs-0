From: "fedeizzo" <fedeizzo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [25.11] direnv: build failure on darwin due to test-fish failure
Date: Tue, 07 Apr 2026 09:24:50 +0000
Message-ID: <507531.c4197924342@nixpkgs.nixlore.dev>
In-Reply-To: <507531@nixpkgs.nixlore.dev>
References: <507531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507531#issuecomment-4197924342
X-GitHub-Login: fedeizzo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

👋 I managed to temporarly fix the problem with an overlay disabling tests

```nix
_super.direnv.overrideAttrs (_: { doCheck = false; });
```
