From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] [python-updates] major updates 2026-11-04
Date: Sat, 21 Nov 2026 22:07:51 +0000
Message-ID: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Recurse into python315Packages, stop recursing into python313Packages
- Various breakages through pytest 9.2, which validates settings more strictly now
- flit-core update to 4.x, many packages still pin 3.x or are incompatible in practice

https://hydra.lossy.network/jobset/nixpkgs/python-updates

---
GitHub: https://github.com/NixOS/nixpkgs/pull/591501
base-commit: d7c18637a40d80b9861ec4740d58faae695f64c6
