From: "liquidnya" <liquidnya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Sat, 24 Jan 2026 21:08:03 +0000
Message-ID: <479368.rc2724611877@nixpkgs.nixlore.dev>
In-Reply-To: <479368.rc2702067863@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev> <479368.rc2702067863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#discussion_r2724611877
X-GitHub-Login: liquidnya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hytale-launcher/package.nix b/pkgs/by-name/hy/hytale-launcher/package.nix
> @@ -0,0 +1,248 @@
> [...]
> +
> +        update "x86_64-linux" \
> +          "$(launcherJq '.download_url.linux.amd64.sha256')" \
> +          "$(launcherJq '.download_url.linux.amd64.url')"
> +
> +        update "aarch64-darwin" \
> +          "$(launcherJq '.download_url.darwin.arm64.sha256')" \
> +          "$(launcherJq '.download_url.darwin.arm64.url')"

> Sure! By the way at the end all these commits will be squashed, we can keep the Co-authered-by on that. I can't add you as a maintainer as you don't have an entry in maintainer-list.nix.

Thank you!
I made an "maintainers: add liquidnya" commit, that you can fast forward to this branch if you want:
```bash
git pull --ff-only https://github.com/liquidnya/nixpkgs.git hytale-launcher-init
```
Fast forward to keep my GPG signature, to be able to verify the `7C2D E075 FA93 D61C C9A7  876F 7966 C19E 32F9 EF06` fingerprint.
I also uploaded my public key to some key servers.
