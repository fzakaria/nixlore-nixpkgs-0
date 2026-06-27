From: "dyfrgi" <dyfrgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bambu-studio: blank 3D viewport on Wayland (NVIDIA)
Date: Sat, 27 Jun 2026 17:33:47 +0000
Message-ID: <498311.c4819734908@nixpkgs.nixlore.dev>
In-Reply-To: <498311@nixpkgs.nixlore.dev>
References: <498311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498311#issuecomment-4819734908
X-GitHub-Login: dyfrgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While withNvidiaGLWorkaround does work, it requires building bambu-studio from source as it's not in the cache with that set. I don't think it's a good solution to the problem. Obviously an upstream fix would be best, but providing a wrapper via symlinkJoin and makeWrapper should allow using the cached binary and still solve the issue.
