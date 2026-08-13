From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.nix_2_35: 2.35.1 -> 2.35.2
Date: Thu, 13 Aug 2026 12:58:11 +0000
Message-ID: <552079.c5280723814@nixpkgs.nixlore.dev>
In-Reply-To: <552079@nixpkgs.nixlore.dev>
References: <552079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552079#issuecomment-5280723814
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-util-tests-run> [ RUN      ] sourceToSink.forcedUnwindUcaughtExceptions
nix-util-tests-run> ../serialise.cc:76: Failure
nix-util-tests-run> Expected equality of these values:
nix-util-tests-run>   uncaughtExceptions
nix-util-tests-run>     Which is: 0
nix-util-tests-run>   1
nix-util-tests-run>
nix-util-tests-run> [  FAILED  ] sourceToSink.forcedUnwindUcaughtExceptions (0 ms)
```

Not sure if this is on my end or a general problem.
