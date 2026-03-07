From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsLLVM.sqlite
Date: Sat, 07 Mar 2026 19:05:34 +0000
Message-ID: <495182.c4017136800@nixpkgs.nixlore.dev>
In-Reply-To: <495182@nixpkgs.nixlore.dev>
References: <495182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495182#issuecomment-4017136800
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since https://github.com/NixOS/nixpkgs/pull/379542/changes/3604e3ae9d333cd7d468a8be4b277adfd9427f1b the `nixos/doc/manual/release-notes/rl-2605.section.md` states that the new glibc does not like to load shared objects with executable stacks and have to mark them non-executable.
