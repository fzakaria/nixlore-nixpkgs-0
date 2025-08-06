From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Revert libx refactor
Date: Wed, 06 Aug 2025 11:26:32 +0000
Message-ID: <431418.c3159767083@nixpkgs.nixlore.dev>
In-Reply-To: <431418@nixpkgs.nixlore.dev>
References: <431418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431418#issuecomment-3159767083
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not the ideal solution, but it's at least not going backwards. Do note though, that if I'm right and it shouldn't be being propagated, the only way we have to fix that is to remove the propagation, and then identify packages that need the additional dependency as part of the staging process.  This means we'll be in the same situation as right now, but it will be the downstream packages that need to be fixed.  (This is why we should be very careful about adding propagations.)
