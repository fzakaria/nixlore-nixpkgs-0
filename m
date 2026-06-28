From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_signal-desktop_1.13.0_=E2=86=92_1.16.0?=
Date: Sun, 28 Jun 2026 17:38:15 +0000
Message-ID: <536370.c4826878011@nixpkgs.nixlore.dev>
In-Reply-To: <536370@nixpkgs.nixlore.dev>
References: <536370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536370#issuecomment-4826878011
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was fixed on https://github.com/NixOS/nixpkgs/pull/535818 so it uses latest pnpm_10 to avoid security issues (available in `nixpkgs-unstable`, not in `nixos-unstable` yet https://nixpk.gs/pr-tracker.html?pr=535818)
Backported to stable a few hours ago https://github.com/NixOS/nixpkgs/pull/536273, just need to wait for it to land https://nixpk.gs/pr-tracker.html?pr=536273
