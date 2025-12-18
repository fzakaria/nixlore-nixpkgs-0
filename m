From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hishel: 0.1.3 -> 1.1.7
Date: Thu, 18 Dec 2025 23:26:56 +0000
Message-ID: <470393.c3672717118@nixpkgs.nixlore.dev>
In-Reply-To: <470393@nixpkgs.nixlore.dev>
References: <470393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470393#issuecomment-3672717118
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for hishel-1.1.7-py3-none-any.whl
       >   - msgpack>=1.1.2 not satisfied by version 1.1.1
       For full logs, run 'nix log /nix/store/3j9mbhdzpi0z9nisn6hfcjm29pb27gac-python3.13-hishel-1.1.7.drv'.
```
I think msgpack need a upgrade, but do I need to upgrade in a separate pr or can I include the upgrade in the current pr? @fabaff
