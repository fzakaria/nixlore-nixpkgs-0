From: "Quipyowert2" <Quipyowert2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.beautifulsoup4
Date: Thu, 14 May 2026 02:07:45 +0000
Message-ID: <519442.c4446807089@nixpkgs.nixlore.dev>
In-Reply-To: <519442@nixpkgs.nixlore.dev>
References: <519442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519442#issuecomment-4446807089
X-GitHub-Login: Quipyowert2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like Launchpad is having issues at the moment. Hydra already has the patch in its cache, but when you built locally, you didn't have a local copy of the patch, so `nix build` had to download it, which failed because Launchpad is throwing 503 Service Unavailable
