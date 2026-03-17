From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py-moneyed: init at 3.0
Date: Tue, 17 Mar 2026 14:21:10 +0000
Message-ID: <500647.r3961152569@nixpkgs.nixlore.dev>
In-Reply-To: <500647@nixpkgs.nixlore.dev>
References: <500647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500647#pullrequestreview-3961152569
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set
```nix
meta.changelog = "https://github.com/py-moneyed/py-moneyed/blob/${finalAttrs.src.tag}/CHANGES.rst";
```
and use `pytestCheckHook`
