From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: 1.9.0 -> 1.9.1
Date: Sat, 12 Sep 2026 17:41:57 +0000
Message-ID: <562613.c5647586666@nixpkgs.nixlore.dev>
In-Reply-To: <562613@nixpkgs.nixlore.dev>
References: <562613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562613#issuecomment-5647586666
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI The lint check failed because the formatter wants:

```
  cargoTestFlags = [
    "--lib"
    "--bins"
  ];
```
