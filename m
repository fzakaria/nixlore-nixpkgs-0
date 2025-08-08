From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] firefox-unwrapped: 141.0.2 -> 141.0.3
Date: Fri, 08 Aug 2025 10:50:57 +0000
Message-ID: <431909.c3167459480@nixpkgs.nixlore.dev>
In-Reply-To: <431909@nixpkgs.nixlore.dev>
References: <431909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431909#issuecomment-3167459480
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The standard is high, because breaking Firefox will prevent the channel from advancing. That may not be the case for every package. Check `nixos/release-combined.nix` for example.
