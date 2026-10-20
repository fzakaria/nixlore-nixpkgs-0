From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victoriametrics: restore pure Go builds on other platforms
Date: Tue, 20 Oct 2026 20:33:02 +0000
Message-ID: <576472.c6300855178@nixpkgs.nixlore.dev>
In-Reply-To: <576472@nixpkgs.nixlore.dev>
References: <576472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576472#issuecomment-6300855178
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve updated to match upstream’s production release configuration in `deployment/docker/Makefile`: CGO is enabled on x86_64-linux and aarch64-linux, and disabled on other platforms.

https://github.com/VictoriaMetrics/VictoriaMetrics/blob/29c43cd2fee05409499a4d1b38e950e1b7f13bd4/deployment/docker/Makefile#L168-L174
