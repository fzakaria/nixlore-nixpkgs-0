From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: playwright-driver.browsers: runtime error when running playwright tests against webkit
Date: Thu, 16 Apr 2026 05:05:42 +0000
Message-ID: <429629.c4257507885@nixpkgs.nixlore.dev>
In-Reply-To: <429629@nixpkgs.nixlore.dev>
References: <429629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429629#issuecomment-4257507885
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@altano nice, so basically what you need is __EGL_VENDOR_LIBRARY_FILENAMES="${mesa}/share/glvnd/egl_vendor.d/50_mesa.json", I'm not sure if we should set it by default though, it looks hardware/driver specific.
