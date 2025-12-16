From: "spk" <spk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ruby_4_0: rename from ruby_3_5, update to 4.0.0-preview3
Date: Tue, 16 Dec 2025 14:01:09 +0000
Message-ID: <471354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471354
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

- Renamed `ruby_3_5` to `ruby_4_0` to reflect Ruby's version renaming
- Updated version from 3.5.0-preview1 to 4.0.0-preview2
- Updated source hash to `sha256-CjMw2ucQMC4R9/AyPoMhmrPGUXmEaRoxLGYvMpxRIOE=`
- Cargo hash remains the same (YJIT dependencies unchanged)

Ruby 3.5.0-preview1 was officially renamed to Ruby 4.0.0-preview2 by the Ruby team. See:
- Initial release: https://www.ruby-lang.org/en/news/2025/04/18/ruby-3-5-0-preview1-released/
- Renamed version: https://www.ruby-lang.org/en/news/2025/11/17/ruby-4-0-0-preview2-released/
- https://bugs.ruby-lang.org/issues/21657

## Test plan

- [x] Built `ruby_4_0` successfully on x86_64-linux
- [x] Verified version output: `ruby 4.0.0preview2 (2025-11-17 master 4fa6e9938c) +YJIT +PRISM [x86_64-linux]`
- [x] Confirmed YJIT support is enabled
- [x] Confirmed PRISM parser is enabled

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/471354
base-commit: 58c4e5738a0a2c8c7fdd0d2ad0a4c76de6f2e38c
