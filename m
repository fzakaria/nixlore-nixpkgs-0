From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slint-viewer: 1.17.0 -> 1.17.1
Date: Fri, 10 Jul 2026 18:03:33 +0000
Message-ID: <540429.c4938149625@nixpkgs.nixlore.dev>
In-Reply-To: <540429@nixpkgs.nixlore.dev>
References: <540429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540429#issuecomment-4938149625
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welp, `Error: Error initializing winit event loop: os error at /build/slint-viewer-1.17.1-vendor/source-registry-0/winit-0.30.13/src/platform_impl/linux/wayland/event_loop/mod.rs:89: The wayland library could not be loaded`. That's probably happened before as well.

Edit: I've a patch in a [seperate PR](https://github.com/NixOS/nixpkgs/pull/540474)
