From: "YarekTyshchenko" <YarekTyshchenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cato-client: 5.5.0.2620 -> 5.7.0.5525
Date: Sun, 17 May 2026 08:32:12 +0000
Message-ID: <520156.c4469925826@nixpkgs.nixlore.dev>
In-Reply-To: <520156@nixpkgs.nixlore.dev>
References: <520156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520156#issuecomment-4469925826
X-GitHub-Login: YarekTyshchenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How to test:
- Build the package and cd into dir
- stop existing cato install with `systemctl stop cato-client.service`
- start cato service with `./cato-clientd systemd` probably as root
- fix permissions on sockets: `chmod o+rw /var/run/cato-sdp.*` also as root
- run client `./cato-sdp status` and `./cato-sdp start`
