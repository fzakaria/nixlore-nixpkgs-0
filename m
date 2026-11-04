From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: avoid redundant bothHave closure and opt.options
Date: Wed, 04 Nov 2026 01:32:13 +0000
Message-ID: <582387.c6620083166@nixpkgs.nixlore.dev>
In-Reply-To: <582387@nixpkgs.nixlore.dev>
References: <582387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582387#issuecomment-6620083166
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will PR a few changes based on top on this PR either tonight or tomorrow. Stats for my config:
```json
{
  "attrset": {
    "lookups": "-1.73%",
    "merges": "-6.07%",
    "mergeCopies": "-0.95%"
  },
  "list": {
    "concats": "-0.1%"
  },
  "parser": {
    "expressions": "+0%"
  },
  "memoryBytes": {
    "envs": "-4.12%",
    "list": "-0.88%",
    "sets": "-1.24%",
    "symbols": "+0%",
    "values": "-1.83%",
    "total": "-1.94%"
  },
  "speed": {
    "primops": "-1.15%",
    "functionCalls": "-4.85%",
    "thunksMade": "-1.83%",
    "thunksAvoided": "-2.93%"
  }
}
```
