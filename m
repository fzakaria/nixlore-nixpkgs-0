From: "chermnyx" <chermnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kdePackages: Plasma 6.5.5 -> 6.6
Date: Thu, 22 Jan 2026 20:14:04 +0000
Message-ID: <479797.c3786483727@nixpkgs.nixlore.dev>
In-Reply-To: <479797@nixpkgs.nixlore.dev>
References: <479797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479797#issuecomment-3786483727
X-GitHub-Login: chermnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's better to remove the session units from `plasma-workspace` package and create separate packages for the x11 session and the wayland session like archlinux does 

I don't know how to set the default session in plasma-login, the only thing I found in the upstream config is Autologin.Session
