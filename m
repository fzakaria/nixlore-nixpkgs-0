From: "cimm" <cimm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalingo: 1.43.3 -> 1.44.0
Date: Tue, 14 Apr 2026 13:16:36 +0000
Message-ID: <509963.r4106178335@nixpkgs.nixlore.dev>
In-Reply-To: <509963@nixpkgs.nixlore.dev>
References: <509963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509963#pullrequestreview-4106178335
X-GitHub-Login: cimm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Built and runs as expected.

```
$ nix-build -A scalingo https://github.com/r-ryantm/nixpkgs/archive/3e1b7bf2550a2533127a70048b22189e75ce9770.tar.gz
$ result/bin/scalingo --version
scalingo version 1.44.0
```

Reviewed-by: cimm <cimm@users.noreply.github.com>
