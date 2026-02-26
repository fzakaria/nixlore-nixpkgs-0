From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 4.91.1 -> 4.115.0
Date: Thu, 26 Feb 2026 00:41:32 +0000
Message-ID: <486785.c3963147723@nixpkgs.nixlore.dev>
In-Reply-To: <486785@nixpkgs.nixlore.dev>
References: <486785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486785#issuecomment-3963147723
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 486785`
Commit: [`4c227bb1c8dbbd62e5017f201b67f8a042db6911`](https://github.com/NixOS/nixpkgs/commit/4c227bb1c8dbbd62e5017f201b67f8a042db6911) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4c227bb1c8dbbd62e5017f201b67f8a042db6911..pull/486785/head))
Merge: [`4cafe8d03d49bbf05a8bff2da06563a109c1cef8`](https://github.com/NixOS/nixpkgs/commit/4cafe8d03d49bbf05a8bff2da06563a109c1cef8)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/22420354838

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- code-server

---
### `aarch64-linux`

  :x: 1 package failed to build:

- code-server

---

Error logs: `aarch64-linux`

code-server
<pre>[23:24:19] Starting &#x27;vscode-reh-web-linux-x64-min&#x27;...
[23:24:19] Starting copy-codicons ...
[23:24:19] Finished copy-codicons after 1 ms
[23:24:19] Starting clean-out-build ...
[23:24:19] Finished clean-out-build after 2 ms
[23:24:19] Starting build-date-file ...
[23:24:19] Finished build-date-file after 1 ms
[23:24:19] Starting compile-api-proposal-names ...
[23:24:19] Starting compilation api-proposal-names...
(node:20154) [DEP0180] DeprecationWarning: fs.Stats constructor is deprecated.
(Use `node --trace-deprecation ...` to show where the warning was created)
[23:24:19] Finished compilation api-proposal-names with 0 errors after 128 ms
[23:24:19] Finished compile-api-proposal-names after 139 ms
[23:24:19] Starting compile-src ...
[23:25:02] [mangler] Done collecting. Classes: 9482. Exported symbols: 11799
[23:25:07] [mangler] Done creating class replacements
[23:25:07] [mangler] Starting prepare rename edits
[23:25:10] Starting compilation...
./ci/build/build-vscode.sh: line 38: 20154 Killed                     node --max-old-space-size=16384 --optimize-for-size ./node_modules/gulp/bin/gulp.js &quot;vscode-reh-web-linux-x64${MINIFY:+-min}&quot;
\</pre>

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
