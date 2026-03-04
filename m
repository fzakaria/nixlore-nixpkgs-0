From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.modal: init at 1.3.5
Date: Wed, 04 Mar 2026 22:25:44 +0000
Message-ID: <493089.r3892390504@nixpkgs.nixlore.dev>
In-Reply-To: <493089@nixpkgs.nixlore.dev>
References: <493089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493089#pullrequestreview-3892390504
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR I opened got merged so you can just update the branch.
```
python3Packages.sigtools: disable a test on py3.14
```
btw the changes you made in the commit above should not work since the package uses `unittestCheckHook`, and `disabledTests` works with `pytestCheckHook`. 
See: 
- https://nixos.org/manual/nixpkgs/stable/#using-unittestcheckhook
- https://nixos.org/manual/nixpkgs/stable/#using-pytestcheckhook
