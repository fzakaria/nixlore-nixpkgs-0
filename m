From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.optuna: 4.4.0 -> 4.5.0
Date: Thu, 28 Aug 2025 11:43:20 +0000
Message-ID: <437881.c3233162611@nixpkgs.nixlore.dev>
In-Reply-To: <437881@nixpkgs.nixlore.dev>
References: <437881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437881#issuecomment-3233162611
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is super weird. When building `python312Packages.beetcamp`, I get the following:
```
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for beetcamp-0.22.0-py3-none-any.whl
  - beets not installed
```
while `beets` is in `dependencies`.
Even weirder, `python313Packages.beetcamp` works just fine...
