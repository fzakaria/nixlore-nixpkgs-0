From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cyrus-sasl: scram channel-binding null dereference allows remote denial of service
Date: Sun, 22 Nov 2026 04:19:53 +0000
Message-ID: <590428.c7074114027@nixpkgs.nixlore.dev>
In-Reply-To: <590428@nixpkgs.nixlore.dev>
References: <590428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590428#issuecomment-7074114027
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applying https://github.com/cyrusimap/cyrus-sasl/commit/45d66335a4a6a59ef07b6fe8f94ac843c1fd3b86 results in
```
applying patch /nix/store/q2yiahq8n50n9ndhar2f4kw0xm868avx-CVE-2026-132138.patch
patching file plugins/scram.c
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file plugins/scram.c.rej
```
