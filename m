From: "Occhioverde" <Occhioverde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cosmic: `assertion 'GDK_IS_WAYLAND_DISPLAY (display)' failed` on Chromium and Electron apps
Date: Sun, 07 Sep 2025 12:45:42 +0000
Message-ID: <439294.c3263750099@nixpkgs.nixlore.dev>
In-Reply-To: <439294@nixpkgs.nixlore.dev>
References: <439294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439294#issuecomment-3263750099
X-GitHub-Login: Occhioverde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, installed adding `pkgs.chromium` to `home.packages` in my Home-Manager config.

I also noticed, however, that setting `chrome://flags/#ozone-platform-hint` to "Wayland" instead of "Default" (or setting `ELECTRON_OZONE_PLATFORM_HINT=wayland` for Electron apps) also fixes the issue; maybe you have that flag set?
