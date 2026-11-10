From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] LibreSSL: Remove unsupported 4.2, make 4.4 the new default
Date: Tue, 10 Nov 2026 18:31:42 +0000
Message-ID: <583359.c6775819223@nixpkgs.nixlore.dev>
In-Reply-To: <583359@nixpkgs.nixlore.dev>
References: <583359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583359#issuecomment-6775819223
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i tried to run a nixpkgs-review overnight after rebasing onto the master/staging merge-base, but unfortunately my computer spent the entire night building libreoffice >.> my overnight build capacity is already allocated to other experiments, for the next few nights, so i don't know if I'll get around to it in the next few days before the cycle starts. any chance you could build some dependents, perhaps with big builds like libreoffice filtered out? maybe building all direct dependents of `libressl` and `netcat` would be enough.
