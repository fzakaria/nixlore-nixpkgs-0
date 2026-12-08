From: "MegaManSec" <MegaManSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gixy: 0.1.21 -> 0.13.0; RFC: switch to maintained fork
Date: Tue, 08 Dec 2026 01:06:10 +0000
Message-ID: <471466.c7501458720@nixpkgs.nixlore.dev>
In-Reply-To: <471466@nixpkgs.nixlore.dev>
References: <471466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471466#issuecomment-7501458720
X-GitHub-Login: MegaManSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mkoppmann fwiw, that line has no effect on notify_push, since nginx already turns keep-alive off for upgraded (ws) connections, and an upgraded connection's idle timeout comes from proxy_read_timeout, not keepalive_timeout. All it does is close HTTP/1.x connections after plain requests to /push/.
