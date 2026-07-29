From: "Tom Pansino" <2768420+tpansino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chatgpt: split into chatgpt and chatgpt-classic
Date: Wed, 29 Jul 2026 03:45:34 +0000
Message-ID: <546948.patch.f207208ebaac@nixpkgs.nixlore.dev>
In-Reply-To: <546948@nixpkgs.nixlore.dev>
References: <546948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546948/commits/f207208ebaac9290e40edb27d8d72413999dc4eb
X-GitHub-Login: tpansino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of July 9, 2026, ChatGPT has renamed their existing desktop app to "ChatGPT Classic" and introduced a new "ChatGPT" app. The new app is intended to eventually replace the old one. The two apps are currently not feature-equivalent, but the new app has most of the existing functionality of the old one.

This change renames the old package to chatgpt-classic and retargets chatgpt at the new app. Both app versions were also updated to latest available.

Assisted-by: Claude Code (Sonnet 5, claude-sonnet-5)
---
[nixlore: this commit changes 53593 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/f207208ebaac9290e40edb27d8d72413999dc4eb.patch
