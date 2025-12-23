From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] srt-xtransmit: init at 0.2.0
Date: Tue, 23 Dec 2025 15:53:57 +0000
Message-ID: <473609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473609
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add [srt-xtransmit](https://github.com/maxsharabayko/srt-xtransmit), a performance/traffic generator tool for [SRT (Secure Reliable Transport)](https://github.com/Haivision/srt).

Also adds myself as a maintainer and picks up maintenance of `iperf2`.

### Commits:
1. `maintainers: add randomizedcoder` - Add myself to maintainer list
2. `srt-xtransmit: init at 0.2.0` - New package
3. `iperf2: add maintainer` - Pick up maintenance of existing package

## Things done

- [x] Built on x86_64-linux
- [ ] Built on aarch64-linux
- [ ] Built on x86_64-darwin
- [ ] Built on aarch64-darwin
- [x] Tested `srt-xtransmit --help` works

## Links

- **srt-xtransmit homepage:** https://github.com/maxsharabayko/srt-xtransmit
- **srt-xtransmit license:** MPL-2.0

---
GitHub: https://github.com/NixOS/nixpkgs/pull/473609
base-commit: d0eea37ff602cc56e929e809aeaa34e0e5e6eb91
