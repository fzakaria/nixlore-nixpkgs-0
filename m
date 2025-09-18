From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: use Markers systemd unit property
Date: Thu, 18 Sep 2025 01:24:39 +0000
Message-ID: <439222.c3305056937@nixpkgs.nixlore.dev>
In-Reply-To: <439222@nixpkgs.nixlore.dev>
References: <439222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439222#issuecomment-3305056937
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the perspective of switch-to-configuration, we could do the equivalent of `systemctl show -p ExecStop` (of which it seems like there are a few (I'm seeing `ExecStop`, `ExecStopEx`, `ExecStopPost`, `ExecStopPostEx`, `ExecStopPre` from systemctl tab-completion on 257.8). If none are set, we could make the service restart instead of stop and start.
