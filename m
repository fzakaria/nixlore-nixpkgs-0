From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vita3k: 4065 -> 4403, build from source, enable on aarch64-{linux,darwin}
Date: Tue, 24 Nov 2026 05:22:15 +0000
Message-ID: <592277.c7122883579@nixpkgs.nixlore.dev>
In-Reply-To: <592277@nixpkgs.nixlore.dev>
References: <592277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592277#issuecomment-7122883579
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you highlight some of the issues you've faced when trying to advance the AppImage approach?

The AppImage build with the new format had some issues with NVIDIA drivers for example. And I focused on getting it working on aarch64-Linux/darwin too 😅

I mainly tested this on a Darwin machine.

Probably not that bad to fix, but since I was changing the package I  didn't spend much time with it before switching to a source build. 

I upstreamed the patches and I will try to get at least most of them merged so the package will get smaller. 

Upstream is not a fan of us using our own FFmpeg, for example, but I will try. They seem fine with the other changes.
