From: "jackboykin" <jackboykin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [staging-next] ghostscript: 10.07.1 -> 10.08.0
Date: Fri, 25 Sep 2026 17:55:40 +0000
Message-ID: <566918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566918
X-GitHub-Login: jackboykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-pick of #566416 from staging. Close if it's not worth bringing forward.

ghostscript 10.08.0 fixes [CVE-2026-39919](https://nvd.nist.gov/vuln/detail/CVE-2026-39919) (CVSS 9.3) and the bugs behind a [public command-execution PoC](https://github.com/v12-security/pocs/tree/main/ghostscript), which can chain into code execution through Dolphin from a single link click.

cc @vcunat @tobim

---
GitHub: https://github.com/NixOS/nixpkgs/pull/566918
base-commit: add458b2a4b92d5e483a9082babb30d74e9b295d
