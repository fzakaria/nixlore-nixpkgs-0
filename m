From: "cimm" <cimm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalingo: 1.46.0 -> 1.47.0
Date: Tue, 30 Jun 2026 06:49:21 +0000
Message-ID: <536826.r4597920505@nixpkgs.nixlore.dev>
In-Reply-To: <536826@nixpkgs.nixlore.dev>
References: <536826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536826#pullrequestreview-4597920505
X-GitHub-Login: cimm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

Built locally and seems to work.

```sh
$ ./result/bin/scalingo --version
scalingo version 1.47.0
$  ./result/bin/scalingo --help
NAME:
   scalingo - Manage your apps and containers

USAGE:
   scalingo [global options] command [command options] [arguments...]

VERSION:
   1.47.0
...
```

Reviewed-by: cimm <cimm@users.noreply.github.com>
