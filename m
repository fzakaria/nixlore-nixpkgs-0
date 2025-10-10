From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kernel: fix clang builds
Date: Fri, 10 Oct 2025 17:32:42 +0000
Message-ID: <449516.c3391416188@nixpkgs.nixlore.dev>
In-Reply-To: <449516@nixpkgs.nixlore.dev>
References: <449516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449516#issuecomment-3391416188
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kloenk rebased your PR onto my rebased branch and retargeted to master (that's slightly ahead of staging-nixos right now and we're not rebuilding anything here anyways).

That being said, it's probably the best knob to just use `pkgsLLVM` here. At least I haven't found a better way (and using the unwrapped binutils breaks the `pkgsLLVM` build in turn).
