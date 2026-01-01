From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: npm will soon no longer support `npm_config_*` environment variables
Date: Thu, 01 Jan 2026 14:11:33 +0000
Message-ID: <475908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475908
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will break many packages that relied on `npm_config_nodedir` working for node-gyp stuff.

Related: https://github.com/npm/cli/issues/8153
Related: https://github.com/nodejs/node-gyp/pull/3196

---
GitHub: https://github.com/NixOS/nixpkgs/issues/475908
