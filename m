From: "last-genius" <last-genius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nyrna: init at v2.26.0
Date: Sun, 22 Feb 2026 17:19:40 +0000
Message-ID: <491786.c3941397583@nixpkgs.nixlore.dev>
In-Reply-To: <491786@nixpkgs.nixlore.dev>
References: <491786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491786#issuecomment-3941397583
X-GitHub-Login: last-genius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moved to 2.26.0 (thanks to nixpkgs now packaging `hotkey_manager_linux` with the patch, however, had to change one the references to it in `pubspec.lock.json` back to 0.2.0 - upstream points to the same patch nix does and they conflict).

Was able to build the package, but not sure how to specify runtime dependencies of `xdotool` and `wmctrl` now - these are not linked dynamically but launched through the shell instead.
