From: "WeetHet" <WeetHet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk4: enable vulkan support on darwin
Date: Sun, 23 Nov 2025 16:06:17 +0000
Message-ID: <462017.c3568110201@nixpkgs.nixlore.dev>
In-Reply-To: <462017@nixpkgs.nixlore.dev>
References: <462017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462017#issuecomment-3568110201
X-GitHub-Login: WeetHet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this change the default rendering backend?

No, and I was running with OpenGL trying to reproduce [this bug](https://gitlab.gnome.org/GNOME/gtk/-/issues/7595), it reproduces with `GSK_RENDERER=vulkan gtk4-demo`, but seemingly the default backend is still OpenGL so this shouldn't be much of an issue
