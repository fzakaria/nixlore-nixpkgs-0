From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: fixes and corrections
Date: Sun, 12 Apr 2026 15:10:39 +0000
Message-ID: <508722.c4231773755@nixpkgs.nixlore.dev>
In-Reply-To: <508722@nixpkgs.nixlore.dev>
References: <508722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508722#issuecomment-4231773755
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried running with `VK_ICD_FILENAMES=` to suppress Vulkan detection and got the same result as the upstream binaries (through their Flatpak): it detects the Nvidia OpenGL drivers but fails with "no compatible surface formats". As this is the same behavior for both this PR and upstream, that's not a blocker and at least shows libGL itself works. As the feature flag for GLES has definitely been removed upstream, I guess users will have to take it to them if OpenGL needs further work. But if they improve their OpenGL support, it will at least directly benefit NixOS users through this PR too.
