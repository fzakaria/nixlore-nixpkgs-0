From: "OneDeuxTriSeiGo" <OneDeuxTriSeiGo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Tue, 20 Oct 2026 17:43:33 +0000
Message-ID: <569770.c6297288909@nixpkgs.nixlore.dev>
In-Reply-To: <569770@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#issuecomment-6297288909
X-GitHub-Login: OneDeuxTriSeiGo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> opencode v2 launches a background service when it spins up.
> Maybe defining a systemd service here would be nice

Yeah it'd definitely be nice for the service to be handled by nixos instead as certain config changes don't persist until the background service is restarted.

Also my agent has been complaining about the way opencode is packaged breaking some "watcher backend"? I haven't really investigated it but it seems separate from the service backend and it might be worthwhile to look into.
