From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: meshtasticd
Date: Tue, 19 May 2026 14:42:43 +0000
Message-ID: <521952.c4488900111@nixpkgs.nixlore.dev>
In-Reply-To: <521952@nixpkgs.nixlore.dev>
References: <521952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521952#issuecomment-4488900111
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the same issue from the beginning and I can't really find the reason.

The `meshtasticd` projects builds well a couple of days after its release, and then, for some reason, the underlying framework (`platformio`) used to build it tries to reach the internet during its build.

I think we should involve the meshtastic's developpers for this. I've already dedicated a couple of hours... without luck sadly.
