From: "nemith" <nemith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudsmith-api: 1.8.7 -> 1.11.1
Date: Fri, 09 Jan 2026 19:15:11 +0000
Message-ID: <477246.c3730254003@nixpkgs.nixlore.dev>
In-Reply-To: <477246@nixpkgs.nixlore.dev>
References: <477246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477246#issuecomment-3730254003
X-GitHub-Login: nemith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cloudsmith-api` is dependency of `cloudsmith-api` however they are not from the same source code.  When this PR was created there was no `cloudsmith-api` version.  Also even the latest `cloudsmith-cli` package doesn't require the latest version (2.0.22).

So really there is no direct reason to bump these together at all.

https://github.com/cloudsmith-io/cloudsmith-cli/blob/master/setup.py#L56C1-L57C1

Anyway I did a PR for the latest `cloudsmith-api` as well https://github.com/NixOS/nixpkgs/pull/478492
