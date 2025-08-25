From: "mora-unie-youer" <mora-unie-youer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prismlauncher: Cannot launch Minecratf (GLFW error 65542: EGL: Failed to get EGL display: Success.)
Date: Mon, 25 Aug 2025 10:32:02 +0000
Message-ID: <435453.c3219714157@nixpkgs.nixlore.dev>
In-Reply-To: <435453@nixpkgs.nixlore.dev>
References: <435453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435453#issuecomment-3219714157
X-GitHub-Login: mora-unie-youer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the similar issue. I fixed this by using latest nixpkgs-unstable on all Nix Flakes that I was importing. Unfortunately this breaks binary cache, but at least it fixes the issue.
https://github.com/NixOS/nixpkgs/issues/436438#issuecomment-3219709123
