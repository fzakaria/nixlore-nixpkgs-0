From: "thebigjc" <thebigjc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcpelauncher-{client,ui-qt}: 1.7.6-qt6 -> 1.8.4-qt6
Date: Sat, 10 Oct 2026 18:22:20 +0000
Message-ID: <567965.c6100739596@nixpkgs.nixlore.dev>
In-Reply-To: <567965@nixpkgs.nixlore.dev>
References: <567965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567965#issuecomment-6100739596
X-GitHub-Login: thebigjc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on x86_64-linux (NixOS 26.05, KDE Plasma 6 Wayland, AMD Ryzen 9 7945HX + Radeon 610M / RTX 4080).

Built and tested `mcpelauncher-ui-qt` and `mcpelauncher-client` from this PR branch:
- Confirmed that `1.8.4-qt6` resolves the "Google Login Error missing Email" (#564995).
- Google Play authentication and token retrieval succeed.
- Downloaded and launched Minecraft Bedrock 1.26.52.3 with `libpairipcore` DRM and Xbox Live signaling functional.

LGTM, ready to merge! cc @aleksana @phanirithvij
