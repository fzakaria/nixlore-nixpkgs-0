From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] herdr: init at 0.7.0
Date: Fri, 15 May 2026 01:44:36 +0000
Message-ID: <518310.c4456162519@nixpkgs.nixlore.dev>
In-Reply-To: <518310@nixpkgs.nixlore.dev>
References: <518310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518310#issuecomment-4456162519
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is zig 0.16 supported? 

I'm getting a build failure. Odd that this looks like a sandbox failure, as I can download manually, but that would show up in your review.

```
error: builder for '/nix/store/qy1zf3g1v7hz8f0pp4c8xizw3vcir4qb-herdr-0.5.8-zig-deps.drv' failed with exit code 1;
       last 25 log lines:
       > /build/libghostty-vt/pkg/sentry/build.zig.zon:9:20: error: unable to connect to server: TlsInitializationFailed
       >             .url = "https://deps.files.ghostty.org/sentry-1220446be831adcca918167647c06c7b825849fa3fba5f22da394667974537a9c77e.tar.gz",
       >                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > /build/libghostty-vt/pkg/harfbuzz/build.zig.zon:9:20: error: unable to connect to server: TlsInitializationFailed
       >             .url = "https://deps.files.ghostty.org/harfbuzz-11.0.0.tar.xz",
       >                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > /build/libghostty-vt/pkg/gtk4-layer-shell/build.zig.zon:13:20: error: unable to connect to server: TlsInitializationFailed
       >             .url = "https://deps.files.ghostty.org/wayland-protocols-258d8f88f2c8c25a830c6316f87d23ce1a0f12d9.tar.gz",
       >                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > /build/libghostty-vt/pkg/wuffs/build.zig.zon:8:20: error: unable to connect to server: TlsInitializationFailed
       >             .url = "https://deps.files.ghostty.org/wuffs-122037b39d577ec2db3fd7b2130e7b69ef6cc1807d68607a7c232c958315d381b5cd.tar.gz",
       >                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > /build/libghostty-vt/pkg/breakpad/build.zig.zon:8:20: error: unable to connect to server: TlsInitializationFailed
       >             .url = "https://deps.files.ghostty.org/breakpad-b99f444ba5f6b98cac261cbb391d8766b34a5918.tar.gz",
       >                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > /build/libghostty-vt/pkg/fontconfig/build.zig.zon:8:20: error: unable to connect to server: TlsInitializationFailed
       >             .url = "https://deps.files.ghostty.org/fontconfig-2.14.2.tar.gz",
       >                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > /build/libghostty-vt/pkg/freetype/build.zig.zon:9:20: error: unable to connect to server: TlsInitializationFailed
       >             .url = "https://deps.files.ghostty.org/freetype-1220b81f6ecfb3fd222f76cf9106fecfa6554ab07ec7fdc4124b9bb063ae2adf969d.tar.gz",
       >                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > /build/libghostty-vt/pkg/dcimgui/build.zig.zon:11:20: error: unable to connect to server: TlsInitializationFailed
       >             .url = "https://deps.files.ghostty.org/DearBindings_v0.17_ImGui_v1.92.5-docking.tar.gz",
       >                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       >
       For full logs, run:
       	nix log /nix/store/qy1zf3g1v7hz8f0pp4c8xizw3vcir4qb-herdr-0.5.8-zig-deps.drv
```
