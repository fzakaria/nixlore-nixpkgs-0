From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus-broker: fix patch hash
Date: Thu, 26 Nov 2026 11:00:48 +0000
Message-ID: <593423.c7190142261@nixpkgs.nixlore.dev>
In-Reply-To: <593423@nixpkgs.nixlore.dev>
References: <593423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593423#issuecomment-7190142261
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, I usually use `--rebuild` though, which has the same effect but doesn't require editing the files. :P

How would that help? AFAIK, that doesn't invalidate FODs that are already in the store, so nix will still use the CA hash for the FOD and use the existing store path, even if the FOD would result in different content when actually executed.
