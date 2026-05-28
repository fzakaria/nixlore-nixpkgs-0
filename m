From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: return nginx config formatter
Date: Thu, 28 May 2026 22:11:56 +0000
Message-ID: <510330.c4568758953@nixpkgs.nixlore.dev>
In-Reply-To: <510330@nixpkgs.nixlore.dev>
References: <510330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510330#issuecomment-4568758953
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running tests for other packages[^1], and they are now failing with:

```
nginx.conf> usage: nginxfmt [-h] [-v] [-] [-p | -b] [-i INDENT]
nginx.conf>                 [--line-endings {auto,unix,windows,crlf,lf}]
nginx.conf>                 [config_files ...]
nginx.conf> nginxfmt: error: unrecognized arguments: --max-empty-lines
```

Seems related to this PR. Might make sense to revert while a proper solution is not found.

@Izorkin @mweinelt

[^1]: `nixpkgs-review pr 522506 -a firefly-iii.tests`
