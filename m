From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pnpm 8 EOL
Date: Sun, 07 Jun 2026 22:26:06 +0000
Message-ID: <529286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529286
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pnpm 8.x reached upstream end-of-life on 2025-04-30 ([support schedule](https://endoflife.date/pnpm)). It tracks Node.js' release cadence and no longer receives updates, so we want to remove the `pnpm_8` package soon. The following packages still reference it and should migrate to newer pnpm version used upstream:

Its highly recommended to migrate to fetchPnpmDeps fetcherVersion=4 too along the way as those packages will require rebuilds anyway, see #494184

- [x] caddyfile-language-server (@pyrox0) https://github.com/NixOS/nixpkgs/pull/532480
- [x] coc-cmake (unmaintained) https://github.com/NixOS/nixpkgs/pull/530409
- [x] it-tools (@akotro) https://github.com/NixOS/nixpkgs/pull/529456
- [x] opentofu-mcp-server (@eana) https://github.com/NixOS/nixpkgs/pull/538087
- [ ] remark42 (@janhencic) https://github.com/umputun/remark42/issues/2085
- [x] vtsls (@kuglimon) https://github.com/NixOS/nixpkgs/pull/485067

Related: pnpm 9 EOL #529285, Node.js 20 EOL #515284

---
GitHub: https://github.com/NixOS/nixpkgs/issues/529286
