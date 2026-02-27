From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: force /bin/sh to remote hosts calls in process.run_wrapper
Date: Fri, 27 Feb 2026 11:56:55 +0000
Message-ID: <494720.r3866555703@nixpkgs.nixlore.dev>
In-Reply-To: <494720@nixpkgs.nixlore.dev>
References: <494720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494720#pullrequestreview-3866555703
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built and successfully tested!

I tested `nixos-rebuild switch --flake .#remote-server --target-host root@remote-server && ssh root@remote-server sudo reboot now` and everything worked.

Reviewed-by: magneticflux- <magneticflux-@users.noreply.github.com>
