From: "DontBlameMe99" <DontBlameMe99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_t3code_0.1.0_=E2=86=92_0.1.5?=
Date: Fri, 30 Oct 2026 18:26:59 +0000
Message-ID: <581069.c6530442408@nixpkgs.nixlore.dev>
In-Reply-To: <581069@nixpkgs.nixlore.dev>
References: <581069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581069#issuecomment-6530442408
X-GitHub-Login: DontBlameMe99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

t3code 0.1.5 is already in nixpkgs master: #580543 was merged on 2026-10-29 and `pkgs/by-name/t3/t3code/unwrapped.nix` now reads `version = "0.1.5"`.

The `nixpkgs-unstable` and `nixos-unstable` channel branches still point at commits from before that merge and currently carry 0.1.2, so 0.1.5 will appear in the channels after the next channel bump.

Closing as already fixed — no separate update PR is needed.
