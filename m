From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xf86-video-amdgpu: undefined symbol: glamor_egl_init_textured_pixmap
Date: Thu, 29 Jan 2026 15:14:09 +0000
Message-ID: <483585.c3818325601@nixpkgs.nixlore.dev>
In-Reply-To: <483585@nixpkgs.nixlore.dev>
References: <483585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483585#issuecomment-3818325601
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That patch has outstanding review comments. Looking at how others have solved this, Arch Linux simply disables `-z,now`:

- https://gitlab.archlinux.org/archlinux/packaging/packages/xf86-video-amdgpu/-/blob/main/PKGBUILD?ref_type=heads
- https://bugs.archlinux.org/task/54845.html
