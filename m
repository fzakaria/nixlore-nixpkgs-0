From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Tracking] boost 1.89 update build failures
Date: Sun, 01 Feb 2026 03:22:30 +0000
Message-ID: <485826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485826
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Boost (specifically, the `boost` name) was updated from 1.87 to 1.89 in https://github.com/NixOS/nixpkgs/pull/460515. 

Some packages have broken as a result.

Known so far:

- [x] `arc_unpacker` @midchildan
- [x] `innoextract` (No maintainers)
- [x] openscad: https://github.com/NixOS/nixpkgs/pull/493813
- [x] `performous` https://github.com/NixOS/nixpkgs/pull/497150
- [ ] `srsran` @hexagonal-sun 
- [x] lucene++：https://github.com/NixOS/nixpkgs/pull/489631
- [x] [`asio`](https://hydra.nixos.org/build/321278287/nixlog/3/tail) `asio_1_32_0`  @Aleksanaa
- [x] `freecad`
- [ ] `freeorion`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/485826
