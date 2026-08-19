From: "salva09" <salva09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] COSMIC stable 1.6.0
Date: Wed, 19 Aug 2026 00:53:48 +0000
Message-ID: <554099.c5336143077@nixpkgs.nixlore.dev>
In-Reply-To: <554099@nixpkgs.nixlore.dev>
References: <554099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554099#issuecomment-5336143077
X-GitHub-Login: salva09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 554099 --additional-package nixosTests.cosmic --additional-package nixosTests.cosmic-noxwayland --additional-package nixosTests.cosmic-autologin --additional-package nixosTests.cosmic-autologin-noxwayland`
Commit: `1f129f079fe0306649f70680bfc32a938f0d07f5`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- cosmic-greeter
- nixosTests.cosmic
- nixosTests.cosmic-autologin
- nixosTests.cosmic-autologin-noxwayland
- nixosTests.cosmic-noxwayland

  :white_check_mark: 43 packages built:

- cosmic-app-library
- cosmic-applets
- cosmic-bg
- cosmic-comp
- cosmic-design-demo
- cosmic-edit
- cosmic-ext-applet-caffeine
- cosmic-ext-applet-external-monitor-brightness
- cosmic-ext-applet-minimon
- cosmic-ext-applet-privacy-indicator
- cosmic-ext-applet-sysinfo
- cosmic-ext-applet-weather
- cosmic-ext-calculator
- cosmic-ext-tweaks
- cosmic-files
- cosmic-icons
- cosmic-idle
- cosmic-initial-setup
- cosmic-launcher
- cosmic-monitor
- cosmic-notifications
- cosmic-osd
- cosmic-panel
- cosmic-player
- cosmic-randr
- cosmic-reader
- cosmic-screenshot
- cosmic-session
- cosmic-settings
- cosmic-settings-daemon
- cosmic-sound-theme
- cosmic-store
- cosmic-term
- cosmic-wallpapers
- cosmic-workspaces-epoch
- examine
- forecast
- libcosmicAppHook
- miro
- oboete
- quick-webapps
- tasks
- xdg-desktop-portal-cosmic

---

cosmic-greeter
<pre>      - /nix/store/lqh9mgqk0ap2i6a06vlayckz8lx147fm-libx11-1.8.13-dev/lib/pkgconfig
      - /nix/store/0hzdj9d1amf1ydaqpq8yax3fl02gig8r-xorgproto-2025.1/share/pkgconfig
      - /nix/store/k2ci45nxy3v4zyn39n38221g1bcgdilx-libxcursor-1.2.3-dev/lib/pkgconfig
      - /nix/store/rn9dz13cvv0765dwjx9gcblh2a5kqnlb-libxi-1.8.3-dev/lib/pkgconfig
      - /nix/store/3z3w81al8hn7iy6pinjjm5fkcjmz1wc8-libxext-1.3.7-dev/lib/pkgconfig
      - /nix/store/638lq2h90d8qdiq1y7kxaqn0gfvz4sfm-libxau-1.0.12-dev/lib/pkgconfig
      - /nix/store/mg2fq7xb0aacd6014h5ppzg3fx45xgif-libxfixes-6.0.2-dev/lib/pkgconfig
      - /nix/store/cmnj3ab5gkpfd8lfch0c0zx26jh3zcib-libxcb-1.17.0-dev/lib/pkgconfig
      - /nix/store/a9sak7p65ywm927z3qv3jnwbz9j6f8g4-wayland-1.26.0-dev/lib/pkgconfig
      - /nix/store/kbz9i48k5nvzzfrdss01lc3vsrsgp1cp-vulkan-loader-1.4.357.0-dev/lib/pkgconfig
      - /nix/store/z380njpj9d2hl07pbs0ih33yfk4j4i25-libinput-1.31.3-dev/lib/pkgconfig
      - /nix/store/bkdf9zk2ysf81kf0ckx7jb5bk8snvny4-systemd-minimal-libs-261.1-dev/lib/pkgconfig
      - /nix/store/bkdf9zk2ysf81kf0ckx7jb5bk8snvny4-systemd-minimal-libs-261.1-dev/share/pkgconfig
      - /nix/store/wgav01db12qb0i7rnzh5s753lyw7rxwr-linux-pam-1.7.2/lib/pkgconfig
      - /nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/pkgconfig

  HINT: you may need to install a package such as dav1d, dav1d-dev or dav1d-devel.
  )
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>
