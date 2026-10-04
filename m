From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/{bot,merge,reviewers}: convert to TypeScript
Date: Sun, 04 Oct 2026 01:34:44 +0000
Message-ID: <569956.rc4175703456@nixpkgs.nixlore.dev>
In-Reply-To: <569956.patch.148a05c8b760@nixpkgs.nixlore.dev>
References: <569956@nixpkgs.nixlore.dev> <569956.patch.148a05c8b760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569956#discussion_r4175703456
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/README.md b/ci/README.md

Hopefully this 'suggestion' renders correctly _(or I guess not)_... Essentially, just `s/JavaScript/TypeScript/g` in ci/README.md:

```suggestion
This code is currently spread out over multiple places and written in both Bash and TypeScript.
The goal is to eventually have all GitHub specific code in `ci/github-script` and written in TypeScript via `actions/github-script`.
A lot of code has already been migrated, but some Bash code still remains.
New CI features need to be introduced in TypeScript, not Bash.
```
