From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livekit-libwebrtc: 125-unstable-2025-07-25 -> 137-unstable-2026-03-12, enable x11 and pipewire, zed-editor: 0.226.5 -> 0.228.0
Date: Tue, 17 Mar 2026 13:40:38 +0000
Message-ID: <478907.c4075046528@nixpkgs.nixlore.dev>
In-Reply-To: <478907@nixpkgs.nixlore.dev>
References: <478907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478907#issuecomment-4075046528
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there anything one could help with to get this PR ready?

If you want to have a shot at it, you can try unvendoring and dynamically linking pipewire through our [mkSystemLibraries](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/li/livekit-libwebrtc/mkSystemLibraries.nix). It's a bit of an odd one because it pulls in two different dependencies for this path in the upstream DEPS: https://github.com/webrtc-sdk/webrtc/blob/a4bd28d99eb9ed3bc8e41ce7b9ce7254ee7308bd/DEPS#L810-L824
