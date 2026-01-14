From: "chermnyx" <chermnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kdePackages: Plasma 6.5.5 -> 6.6
Date: Wed, 14 Jan 2026 10:45:56 +0000
Message-ID: <479797.c3748921458@nixpkgs.nixlore.dev>
In-Reply-To: <479797@nixpkgs.nixlore.dev>
References: <479797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479797#issuecomment-3748921458
X-GitHub-Login: chermnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you add a way to disable kwin-x11 and x11 session? I think it's possible to run the wayland session without x11 dependencies 

> `environment.plasma6.excludePackages = [ pkgs.kdePackages.kwin-x11 ]`?

Thanks. It works but it still installs plasma x11 session

Also, for some reason the x11 sessions becomes the default session in plasma-login display manager
