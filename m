From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Node.js 22 end-of-life
Date: Sun, 01 Nov 2026 22:32:09 +0000
Message-ID: <581880.c6564868313@nixpkgs.nixlore.dev>
In-Reply-To: <581880@nixpkgs.nixlore.dev>
References: <581880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581880#issuecomment-6564868313
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the `gsd` entry: https://github.com/NixOS/nixpkgs/pull/581972 replaces the archived GSD 2 package with OpenGSD Pi and keeps `gsd` as an alias to `opengsd`.

The PR now replaces `nodejs_22` with Nixpkgs' default `nodejs`, validated with Node.js 24.21.0. The Linux build and runtime checks pass, including the native PTY module. Neither the build dependency graph nor the runtime closure contains Node.js 22.

This addresses the `gsd` entry when the PR is merged.

Assisted-by: Codex (gpt-6.1-sol)
