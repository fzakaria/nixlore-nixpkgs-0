From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gopls: build failure on darwin systems during versionCheckPhase
Date: Tue, 03 Feb 2026 18:43:58 +0000
Message-ID: <473777.c3843033684@nixpkgs.nixlore.dev>
In-Reply-To: <473777@nixpkgs.nixlore.dev>
References: <473777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473777#issuecomment-3843033684
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should be fixed in [#486453](https://github.com/NixOS/nixpkgs/pull/486453), please review.

yes, thanks for the fix

```
❯ nix build --log-format internal-json github:NixOS/nixpkgs/b093fe18975351e86656cfc32780642c6d62bc57#gopls |& nom --json
unpacking 'github:NixOS/nixpkgs/b093fe18975351e86656cfc32780642c6d62bc57' into the Git cache
Finished at 12:43:11 after 13s
```
