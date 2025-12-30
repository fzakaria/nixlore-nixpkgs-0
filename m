From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: certificate-ripper
Date: Tue, 30 Dec 2025 14:51:48 +0000
Message-ID: <475225.c3699588717@nixpkgs.nixlore.dev>
In-Reply-To: <475225@nixpkgs.nixlore.dev>
References: <475225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475225#issuecomment-3699588717
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried to do `nix-build -A certificate-ripper.src --check` (which is basically: download from cache and then rebuild it manually, then compare mismatches (if it didn't fail to rebuild))
and it does not fail.
