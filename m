From: "mkorje" <mkorje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vvenc: fix pkg-config paths
Date: Wed, 15 Jul 2026 12:03:49 +0000
Message-ID: <542209.c4980302246@nixpkgs.nixlore.dev>
In-Reply-To: <542209@nixpkgs.nixlore.dev>
References: <542209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542209#issuecomment-4980302246
X-GitHub-Login: mkorje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 10 failing packages seem to be pre-existing failures? I ran the `nixpkgs-review` on the latest master commit and the results are the same.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --package python313Packages.manim --package auto-editor --package python313Packages.vmas --package tdarr --package ffmpeg_7-full --package handbrake --package python313Packages.gdsfactory --package python313Packages.pyrender --package python314Packages.pyglet --package manim --package peek --package imagination --package vvenc --package tdarr-server --package tdarr-node --package python314Packages.moderngl-window --package python314Packages.pyrender --package midivisualizer --package python313Packages.pytmx --package liquidsoap --package jellyfin-ffmpeg --package displaycal --package python313Packages.pyglet --package ffcast --package rofi-screenshot --package escrotum --package giph --package python313Packages.manimgl --package printrun --package wlr-layout-ui --package jellyfin --package python314Packages.pytmx --package kdePackages.kdenlive --package ffmpeg-full --package restream --package audiobookshelf --package git-sim --package python314Packages.manimgl --package python313Packages.moderngl-window --package immich --package manim-slides --package tone`
Commit: `6d7e4652efb6966312774d4926493195ae532f88`

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- git-sim
- handbrake
- manim
- manim-slides
- python313Packages.gdsfactory
- python313Packages.manim
- python313Packages.vmas
- tdarr
- tdarr-node
- tdarr-server

  :white_check_mark: 32 packages built:

- audiobookshelf
- auto-editor
- displaycal
- escrotum
- ffcast
- ffmpeg-full
- ffmpeg_7-full
- giph
- imagination
- immich
- jellyfin
- jellyfin-ffmpeg
- kdePackages.kdenlive
- liquidsoap
- midivisualizer
- peek
- printrun
- python313Packages.manimgl
- python313Packages.moderngl-window
- python313Packages.pyglet
- python313Packages.pyrender
- python313Packages.pytmx
- python314Packages.manimgl
- python314Packages.moderngl-window
- python314Packages.pyglet
- python314Packages.pyrender
- python314Packages.pytmx
- restream
- rofi-screenshot
- tone
- vvenc
- wlr-layout-ui
