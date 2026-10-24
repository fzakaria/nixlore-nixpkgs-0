From: "Popax21" <Popax21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildFHSEnv: bind /etc/egl to fix EGL on NVIDIA systems
Date: Sat, 24 Oct 2026 16:08:11 +0000
Message-ID: <578041.c6386439885@nixpkgs.nixlore.dev>
In-Reply-To: <578041@nixpkgs.nixlore.dev>
References: <578041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578041#issuecomment-6386439885
X-GitHub-Login: Popax21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick turnaround! To briefly flag the 32 bit follow up issue: should I open a second PR that merges both the 64bit and 32bit driver's platform definitions into `/etc/egl` to fix 32bit Wayland OpenGL apps, or is there some other design (or a nofix outcome) that's preferred here (given that, if I read the room right, `/etc/egl` existing at all is already sort-of a hack)?
