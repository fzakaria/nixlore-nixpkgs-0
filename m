From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.nspawn-interactive: use standard wait timeouts
Date: Sun, 25 Oct 2026 15:01:00 +0000
Message-ID: <578540.c6399223623@nixpkgs.nixlore.dev>
In-Reply-To: <578540@nixpkgs.nixlore.dev>
References: <578540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578540#issuecomment-6399223623
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh nice, the log narrows it down. `:0.0` is from the driver, it explicitly [sets](https://github.com/NixOS/nixpkgs/blob/87cce2ca8aa26aded9844b65c8329a7bd1d8d483/nixos/lib/test-driver/src/test_driver/machine/__init__.py#L1941) it. Let me poke at it again.
