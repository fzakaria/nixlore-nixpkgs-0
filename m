From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] decent-sampler: 1.12.14 -> 1.13.5, add kaptcha0 as maintainer
Date: Tue, 19 Aug 2025 07:18:22 +0000
Message-ID: <434901.r3131036504@nixpkgs.nixlore.dev>
In-Reply-To: <434901@nixpkgs.nixlore.dev>
References: <434901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434901#pullrequestreview-3131036504
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Builds, but it doesn't seem to run anymore:
```console
$ ./results/decent-sampler-x86_64-linux/bin/decent-sampler 
decent-sampler: error while loading shared libraries: libexpat.so.1: cannot open shared object file: No such file or directory

```
