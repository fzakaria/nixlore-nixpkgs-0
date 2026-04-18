From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ipu6, nixos/v4l2-relayd: fix device visibility, relay stability, and PipeWire integration
Date: Sat, 18 Apr 2026 15:36:04 +0000
Message-ID: <511061.c4274013097@nixpkgs.nixlore.dev>
In-Reply-To: <511061@nixpkgs.nixlore.dev>
References: <511061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511061#issuecomment-4274013097
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change also makes the camera work via Pipewire in browsers when the `media.webrtc.camera.allow-pipewire` (Firefox) or `enable-webrtc-pipewire-camera` (Chromium) config option is true.
