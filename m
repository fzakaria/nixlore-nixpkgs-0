From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rspamd: 3.14.3 -> 4.0.1
Date: Sun, 26 Apr 2026 12:04:51 +0000
Message-ID: <505081.c4321980128@nixpkgs.nixlore.dev>
In-Reply-To: <505081@nixpkgs.nixlore.dev>
References: <505081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505081#issuecomment-4321980128
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Added migration info to release notes.
- Cleaned up dependencies
- Enabled luajit by default
- Dropped hyperscan option (package is dead license-wise), we're all in on vectorscan now
- NixOS tests succeed (aarch64-linux & x86_64-linux) :partying_face: 
- NixOS Mailserver tests succeed (x86_64-linux) :tada:
