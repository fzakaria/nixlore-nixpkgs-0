From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ardour: add aarch64-darwin support
Date: Sun, 22 Mar 2026 14:15:32 +0000
Message-ID: <502132.c4106329018@nixpkgs.nixlore.dev>
In-Reply-To: <502132@nixpkgs.nixlore.dev>
References: <502132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502132#issuecomment-4106329018
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/paseri3739/Ardour-macOS-arm64/blob/main/README.md
This document explains much of my work. The patches were mainly needed to accurately replicate the official build stack and correctly load libraries on macOS.
Ardour has many fixed libraries, but they are very old. Using the nixpkgs libraries directly for dependency resolution resulted in some libraries becoming unresolved at runtime, leading to crashes.
