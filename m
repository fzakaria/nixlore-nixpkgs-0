From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steelix: refactor to wrap helix, fix missing themes and grammars
Date: Thu, 02 Jul 2026 07:54:25 +0000
Message-ID: <529840.c4863468476@nixpkgs.nixlore.dev>
In-Reply-To: <529840@nixpkgs.nixlore.dev>
References: <529840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529840#issuecomment-4863468476
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found these in the log:

```bash
2026-07-02T07:51:53.623 helix_core::syntax [ERROR] Failed to compile highlights for 'rust': invalid node type "type_parameter"
  --> 82:2
    |
 82 | (type_parameter
    |  ^^^^^^^^^^^^^^
 83 |   name: (type_identifier) @type.parameter)
    |
```
