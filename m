From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] [python-updates] Major updates 2025-08-05
Date: Tue, 05 Aug 2025 02:51:12 +0000
Message-ID: <431074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431074
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jobset: https://hydra.lossy.network/jobset/nixpkgs/python-updates
Review-Reports: https://shells.darmstadt.ccc.de/~hexa/799.html

### Known issues:
- pytest 8.4 errors out on async functions when no async plugin is handling them
- pytest-asyncio 1.0 removes the `event_loop` fixture
- pytest-aiohttp needs to be overridden when pytest-asyncio_0 is required in parallel
- pytest 8.3 was introduced to counter ` Failed: 'yield' keyword is allowed in fixtures, but not in tests`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/431074
base-commit: 8e3d4869a5dfcb69393a1598431292ff65622746
