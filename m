From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] miniflux: 2.3.2 -> 2.3.3
Date: Sun, 26 Jul 2026 15:45:04 +0000
Message-ID: <545826.c5084194771@nixpkgs.nixlore.dev>
In-Reply-To: <545826@nixpkgs.nixlore.dev>
References: <545826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545826#issuecomment-5084194771
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/miniflux/v2/pull/4463 is a breaking change, and I am not yet sure what to make of it.

Edit: I forgot that `systemd.services.miniflux.serviceConfig.RuntimeDirectoryMode` already defaults to `0750`, so this is probably fine.
