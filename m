From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disk_indicator: fix version, license
Date: Wed, 29 Jul 2026 12:59:19 +0000
Message-ID: <546923.rc3674445551@nixpkgs.nixlore.dev>
In-Reply-To: <546923.rc3674381791@nixpkgs.nixlore.dev>
References: <546923@nixpkgs.nixlore.dev> <546923.rc3674381791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546923#discussion_r3674445551
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/disk_indicator/package.nix b/pkgs/by-name/di/disk_indicator/package.nix

Also, judging by the actual errors produced, it might make more sense to add `-Wnounused-result -Wunused-parameter` instead of removing `-Werror`.

Actually, the second one might not be needed if instead of `void handle_signal(int sig)` a few lines below we do something like `void handle_signal(int /* sig */)`.
