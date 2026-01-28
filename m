From: "locnide" <locnide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] zotero: 7.0.30 -> 8.0.2, build from source
Date: Wed, 28 Jan 2026 20:53:32 +0000
Message-ID: <483099.c3813877885@nixpkgs.nixlore.dev>
In-Reply-To: <483099@nixpkgs.nixlore.dev>
References: <483099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483099#issuecomment-3813877885
X-GitHub-Login: locnide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried to add all the following packages from firefox-wrapper (and the `lib64` path as well), without success: udev libva libgbm libnotify libxscrnsaver cups vulkan-loader libcanberra-gtk3 wayland mesa

It seems that `libGL` provides `libEGL.so` and it start without the glxtest errors.

(it does not solve the menu issues though)
