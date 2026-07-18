From: "agarmu" <agarmu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc-cli: test lua and server features are enabled by default
Date: Sat, 18 Jul 2026 01:57:36 +0000
Message-ID: <540913.c5009322045@nixpkgs.nixlore.dev>
In-Reply-To: <540913@nixpkgs.nixlore.dev>
References: <540913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540913#issuecomment-5009322045
X-GitHub-Login: agarmu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails completely for me with the message:
```
error: derivation 'y34154bz619yahmivmqmla21i52nqp6q-pandoc-cli-3.7.0.2.drv' may not be deterministic: outputs differ
         output '/nix/store/9i56v0abykhg3x17v23c8xjd225y2900-pandoc-cli-3.7.0.2' differs
```
