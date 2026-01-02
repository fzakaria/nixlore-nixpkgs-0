From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arandr: make xrandr a propagated build input
Date: Fri, 02 Jan 2026 17:25:56 +0000
Message-ID: <476233.c3705860253@nixpkgs.nixlore.dev>
In-Reply-To: <476233@nixpkgs.nixlore.dev>
References: <476233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476233#issuecomment-3705860253
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the explanation :)
Let's keep this simpler solution instead of manually patching in Nix store paths.

I'm probably misunderstanding something, but this doesn't seem to pollute the environment. By having `arandr` in `environment.systemPackages`, I cannot directly run `xrandr`.
