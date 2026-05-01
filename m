From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bcc: apply upstream patch
Date: Fri, 01 May 2026 18:34:14 +0000
Message-ID: <515569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515569
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes an issue with recent kernels (6.19 and later): https://github.com/iovisor/bcc/issues/5501. Tested by running `execsnoop` on 7.0.0 and 6.18.22.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/515569
base-commit: 4b25572649e151d2128cd5333d3646d66d37adee
