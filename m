From: "scottmckendry" <scottmckendry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twingate: 2026.160.6555 -> 2026.239.6882
Date: Sun, 18 Oct 2026 07:22:59 +0000
Message-ID: <575463.c6247095649@nixpkgs.nixlore.dev>
In-Reply-To: <575463@nixpkgs.nixlore.dev>
References: <575463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575463#issuecomment-6247095649
X-GitHub-Login: scottmckendry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> does it make sense to set meta.mainProgram?

@pbsds correct me if I'm wrong, but we'd still need a symlink in the install phase - I believe this is what the upstream .deb is doing.
