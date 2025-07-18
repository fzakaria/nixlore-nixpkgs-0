From: "xllvrr" <xllvrr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: error: pnpm.fetchDeps: `fetcherVersion` is not set, see https://nixos.org/manual/nixpkgs/stable/#javascript-pnpm-fetcherVersion.
Date: Fri, 18 Jul 2025 07:06:04 +0000
Message-ID: <426301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426301
X-GitHub-Login: xllvrr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying to update my NixOS setup and hadn't changed anything since the last successful rebuild (last week) but encountered this issue. I'm not sure what would have caused it since there have been no changes. My setup is here: https://github.com/xllvrr/nixconf

```
┏━ 1 Errors: 
┃ error:
┃        … while calling the 'head' builtin
┃          at /nix/store/3abvz230bn897gbja4y653jx152m9fqw-source/lib/attrsets.nix:1534:13:
┃          1533|           if length values == 1 || pred here (elemAt values 1) (head values) then
┃          1534|             head values
┃              |             ^
┃          1535|           else
┃ 
┃        … while evaluating the attribute 'value'
┃          at /nix/store/3abvz230bn897gbja4y653jx152m9fqw-source/lib/modules.nix:1086:7:
┃          1085|     // {
┃          1086|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
┃              |       ^
┃          1087|       inherit (res.defsFinal') highestPrio;
┃ 
┃        … while evaluating the option `system.build.toplevel':
┃ 
┃        … while evaluating definitions from `/nix/store/3abvz230bn897gbja4y653jx152m9fqw-source/nixos/modules/system/activation/top-level.nix':
┃ 
┃        (stack trace truncated; use '--show-trace' to show the full, detailed trace)
┃ 
┃        error: pnpm.fetchDeps: `fetcherVersion` is not set, see https://nixos.org/manual/nixpkgs/stable/#javascript-pnpm-fetcherVersion.
┣━━━                                                            
┗━ ∑ ⚠ Exited with 1 errors reported by nix at 14:58:52 after 3s
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/426301
