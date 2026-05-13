From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 1.3.13 -> 1.4.0
Date: Wed, 13 May 2026 15:55:04 +0000
Message-ID: <519796.c4442839452@nixpkgs.nixlore.dev>
In-Reply-To: <519796@nixpkgs.nixlore.dev>
References: <519796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519796#issuecomment-4442839452
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building `opencode` with bun v1.3.14 results in a broken binary:

```
[bsh] > dist/opencode-linux-x64/bin/opencode
Segmentation fault         (core dumped) dist/opencode-linux-x64/bin/opencode
```

`gitlab-duo`:

```
 > result/bin/duo --version
fish: Job 1, 'result/bin/duo --version' terminated by signal SIGSEGV (Address boundary error)
```

`filen-cli`:

```
 > result/bin/filen --version
fish: Job 1, 'result/bin/filen --version' terminated by signal SIGSEGV (Address boundary error)
```
