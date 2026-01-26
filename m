From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cudnn: add missing nvrtc runtime dependency
Date: Mon, 26 Jan 2026 23:21:31 +0000
Message-ID: <471394.c3802228228@nixpkgs.nixlore.dev>
In-Reply-To: <471394@nixpkgs.nixlore.dev>
References: <471394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471394#issuecomment-3802228228
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for including the link to the error message describing the missing library!

I looked through the docs all the way back to 8.5 and it seems like it's always needed it (at least for that code path you hit), so it's good to add this without being conditioned on some version.
