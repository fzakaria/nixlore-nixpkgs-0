From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.triton: 3.6.0 -> 3.7.0; python3Packages.torch: 2.11.0 -> 2.12.0
Date: Tue, 02 Jun 2026 13:22:41 +0000
Message-ID: <519925.c4602809363@nixpkgs.nixlore.dev>
In-Reply-To: <519925@nixpkgs.nixlore.dev>
References: <519925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519925#issuecomment-4602809363
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When it's not CUDA it's ROCm :')

```
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: torch
/nix/store/c0nsc99agjjjipgk72zncp54l42xbf37-python-imports-check-hook.sh/nix-support/setup-hook: line 6: 139641 Segmentation fault         (core dumped)
```

cc @LunNova
