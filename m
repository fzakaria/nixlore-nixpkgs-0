From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: use Markers systemd unit property
Date: Sun, 12 Oct 2025 19:18:23 +0000
Message-ID: <439222.c3395246339@nixpkgs.nixlore.dev>
In-Reply-To: <439222@nixpkgs.nixlore.dev>
References: <439222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439222#issuecomment-3395246339
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe more interestingly, according to the second last sentence in https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html#ExecStop=, the `ExecStop*` commands are ran even when restarting a unit. So, maybe we never need to "stop and start" units? Would be interesting to know the history of that in switch-to-configuration.
