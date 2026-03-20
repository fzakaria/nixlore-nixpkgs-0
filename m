From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Fri, 20 Mar 2026 14:21:17 +0000
Message-ID: <500971.c4098311209@nixpkgs.nixlore.dev>
In-Reply-To: <500971@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#issuecomment-4098311209
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It works in the other PR:)

@SomeoneSerge when i run this in your PR branch:

```console
Executing pytestCheckPhase
pytest flags: -m pytest
============================= test session starts ==============================
platform darwin -- Python 3.13.12, pytest-9.0.2, pluggy-1.6.0
rootdir: /nix/var/nix/builds/nix-13868-663597863/source
configfile: pyproject.toml
collected 1 item

nix_required_mounts.py .                                                 [100%]

============================== 1 passed in 0.01s ===============================
Finished executing pytestCheckPhase
```

it works but does not contain tests. as soon as i throw a test_bla.py python into the folder, pytest comes up with all kinds of errors that led me to create a "real project" folder.
