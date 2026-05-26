From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-x11: patched Discord Canary NVENC screenshare regresses after NVIDIA kernel-modules refactor
Date: Tue, 26 May 2026 06:36:25 +0000
Message-ID: <523958.c4541215892@nixpkgs.nixlore.dev>
In-Reply-To: <523958@nixpkgs.nixlore.dev>
References: <523958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523958#issuecomment-4541215892
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For user-mode drivers, I simply replaced the vendored ones with EGL platforms compiled from source and renamed the Vulkan ICD file; see https://github.com/NixOS/nixpkgs/pull/498612/changes#diff-98b29c6e49617265eccb2562afa3a70ba277e6af9508d908c001a4ed398b5e48R83 .
You can try #521343.
