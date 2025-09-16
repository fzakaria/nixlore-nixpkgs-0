From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mieru: 3.19.1 -> 3.19.2
Date: Tue, 16 Sep 2025 19:40:49 +0000
Message-ID: <441759.c3300109854@nixpkgs.nixlore.dev>
In-Reply-To: <441759@nixpkgs.nixlore.dev>
References: <441759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441759#issuecomment-3300109854
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 441759`
Commit: [`5887e9faf2e0ec277240c673c63d8ca07d813bb5`](https://github.com/NixOS/nixpkgs/commit/5887e9faf2e0ec277240c673c63d8ca07d813bb5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5887e9faf2e0ec277240c673c63d8ca07d813bb5..pull/441759/head))
Merge: [`57dfb0c82b378ccd765d16db28819870a3226166`](https://github.com/NixOS/nixpkgs/commit/57dfb0c82b378ccd765d16db28819870a3226166)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/17776807036

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mieru

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mieru

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mieru

---

Error logs: `x86_64-darwin`

mieru
<pre>Remote requested to shut down Session{id=490767292, local=[::1]:49864, remote=[::1]:57741}
Closing Session{id=490767292, local=[::1]:49864, remote=[::1]:57741}
Remote received the request from Session{id=490767292, local=[::]:57741, remote=[::1]:49864} to shut down
Closed Session{id=490767292, local=[::]:57741, remote=[::1]:49864}
Closed Session{id=490767292, local=[::1]:49864, remote=[::1]:57741}
Closing Session{id=4228495149, local=[::]:57741, remote=[::1]:49864}
Remote requested to shut down Session{id=4228495149, local=[::1]:49864, remote=[::1]:57741}
Closing Session{id=4228495149, local=[::1]:49864, remote=[::1]:57741}
Remote received the request from Session{id=4228495149, local=[::]:57741, remote=[::1]:49864} to shut down
Closed Session{id=4228495149, local=[::1]:49864, remote=[::1]:57741}
Closed Session{id=4228495149, local=[::]:57741, remote=[::1]:49864}
Closing client multiplexer
Session 4228495149 is not registered to PacketUnderlay{local=[::1]:49864, mtu=1400}
Closing PacketUnderlay{local=[::]:57741, remote=[::1]:49864, mtu=1400}
Closing server multiplexer
Closing PacketUnderlay{local=[::1]:49864, mtu=1400}
Initializing server multiplexer
FAIL
FAIL	github.com/enfein/mieru/v3/pkg/protocol	4.606s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mieru

---

Error logs: `aarch64-darwin`

mieru
<pre>Closing Session{id=1070089316, local=[::1]:65268, remote=[::1]:50628}
Remote received the request from Session{id=1070089316, local=[::]:50628, remote=[::1]:65268} to shut down
Closed Session{id=1070089316, local=[::1]:65268, remote=[::1]:50628}
Closed Session{id=1070089316, local=[::]:50628, remote=[::1]:65268}
Session 1070089316 is not registered to PacketUnderlay{local=[::1]:65268, mtu=1400}
Closing Session{id=793532280, local=[::]:50628, remote=[::1]:65268}
Remote requested to shut down Session{id=793532280, local=[::1]:65268, remote=[::1]:50628}
Closing Session{id=793532280, local=[::1]:65268, remote=[::1]:50628}
Remote received the request from Session{id=793532280, local=[::]:50628, remote=[::1]:65268} to shut down
Closed Session{id=793532280, local=[::1]:65268, remote=[::1]:50628}
Closed Session{id=793532280, local=[::]:50628, remote=[::1]:65268}
Closing client multiplexer
Closing PacketUnderlay{local=[::]:50628, remote=[::1]:65268, mtu=1400}
Closing server multiplexer
Closing PacketUnderlay{local=[::1]:65268, mtu=1400}
Session 793532280 is not registered to PacketUnderlay{local=[::1]:65268, mtu=1400}
Initializing server multiplexer
FAIL
FAIL	github.com/enfein/mieru/v3/pkg/protocol	4.308s
FAIL</pre>
