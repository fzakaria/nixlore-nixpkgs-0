From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-swift: 0.7.1 -> 0.7.2
Date: Mon, 04 May 2026 14:33:38 +0000
Message-ID: <516444.c4371900020@nixpkgs.nixlore.dev>
In-Reply-To: <516444@nixpkgs.nixlore.dev>
References: <516444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516444#issuecomment-4371900020
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you are listed as maintainer though

```
builtins.head tree-sitter-grammars.tree-sitter-swift.meta.maintainers
{
  email = "andrea.ciceri@autistici.org";
  github = "aciceri";
  githubId = 2318843;
  name = "Andrea Ciceri";
}
```

I wonder what packages the bot sees in : 

>❌ aciceri is a maintainer of all touched packages on the master branch.

this might explain why it sees `amaanq / uncenter` as maintainers. Maybe it's listed in the action output ?
