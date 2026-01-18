From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskellPackages: fix some pkgsCross.ucrt64 packages
Date: Sun, 18 Jan 2026 20:24:34 +0000
Message-ID: <481185.c3765709100@nixpkgs.nixlore.dev>
In-Reply-To: <481185@nixpkgs.nixlore.dev>
References: <481185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481185#issuecomment-3765709100
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yikes, mass rebuild. Likely coming from either vector, basement or crypton-x509-system. For the later 2, I applied the patch unconditionally, but it could also have gone on configuration-windows.nix.
