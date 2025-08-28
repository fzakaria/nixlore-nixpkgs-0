From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross-compiled nginx: HTTP/2 SSL bad header
Date: Thu, 28 Aug 2025 12:36:26 +0000
Message-ID: <437626.c3233332205@nixpkgs.nixlore.dev>
In-Reply-To: <437626@nixpkgs.nixlore.dev>
References: <437626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437626#issuecomment-3233332205
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, there is an issue on the nginx bug tracker that states

> Cross-compilation is not supported by nginx, and your attempts to cross-compile nginx are expected to fail, notably in `auto/sizeof` […] Consider building natively instead.

https://trac.nginx.org/nginx/ticket/2240
