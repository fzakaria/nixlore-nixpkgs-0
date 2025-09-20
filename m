From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glfw3-minecraft: add Wayland patches
Date: Sat, 20 Sep 2025 07:57:57 +0000
Message-ID: <444090.c3314750415@nixpkgs.nixlore.dev>
In-Reply-To: <444090@nixpkgs.nixlore.dev>
References: <444090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444090#issuecomment-3314750415
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wayland? It didn't even start up for me, because of the missing glfwSetWindowIconWayland implementation (ignore-no-set-window-icon.patch). The rest of the patches I pulled in, because they supposedly fix issues that sounded annoying (I didn't actually test whether they occur without, but they definitely don't with).
