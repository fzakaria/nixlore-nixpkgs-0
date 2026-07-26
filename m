From: "edror12" <edror12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellium-desktop: init at 0-unstable-2026-07-23
Date: Sun, 26 Jul 2026 22:29:36 +0000
Message-ID: <546102.c5085701609@nixpkgs.nixlore.dev>
In-Reply-To: <546102@nixpkgs.nixlore.dev>
References: <546102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546102#issuecomment-5085701609
X-GitHub-Login: edror12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Adds Jellium Desktop, the new Jellyfin desktop client built with Rust, CEF, and mpv.

This is distinct from the existing `jellyfin-desktop` package in nixpkgs, which packages the deprecated Qt/Qt WebEngine client.

The package builds Jellium Desktop from source and separately packages the required CEF runtime.

## Testing

* Built successfully on `x86_64-linux`
* Application launches from the desktop entry
* Video playback works
* Hardware-accelerated playback works
* Wayland tested
