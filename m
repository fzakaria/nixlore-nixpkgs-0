From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: make package more configurable
Date: Sun, 23 Aug 2026 03:07:15 +0000
Message-ID: <553430.c5383930272@nixpkgs.nixlore.dev>
In-Reply-To: <553430@nixpkgs.nixlore.dev>
References: <553430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553430#issuecomment-5383930272
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse I was wondering if you think this PR could benefit from the same kind of commentary that `ffmpeg-headless` does in the same file? Like explain why `logindSupport` and `udevSupport` exist and leave some breadcrumbs so we know what to clean up if pipewire drops the dependency on systemd in the future.

https://github.com/user-attachments/assets/8bfea952-9832-4f28-b217-96af06b8b81c
