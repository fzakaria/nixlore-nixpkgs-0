From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.64.0 -> 0.67.0
Date: Sun, 19 Jul 2026 23:58:38 +0000
Message-ID: <540920.c5017852738@nixpkgs.nixlore.dev>
In-Reply-To: <540920@nixpkgs.nixlore.dev>
References: <540920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540920#issuecomment-5017852738
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the trailer usually goes on the commit message itself:

```
git log --format=%B -n 1 ponyc/0.67.0 | git interpret-trailers --parse
# empty

# example commit with a trailer
git log --format=%B -n 1 43908e0d124b5332ae496d699b69c5f3fa3b5465 | git interpret-trailers --parse
# => Assisted-By: Claude Opus 4.7/4.8 era Claude models
```
