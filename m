From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: playwright-driver.browsers: runtime error when running playwright tests against webkit
Date: Wed, 15 Apr 2026 20:24:17 +0000
Message-ID: <429629.c4255212056@nixpkgs.nixlore.dev>
In-Reply-To: <429629@nixpkgs.nixlore.dev>
References: <429629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429629#issuecomment-4255212056
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@altano Could you check whether `WEBKIT_DISABLE_DMABUF_RENDERER: 1` helps? That should bring webkit to fall back to software rendering, i think. Alternatively, `xvfb-run` in front could help by providing a virtual X11 server that might be enough to provide an EGL context
