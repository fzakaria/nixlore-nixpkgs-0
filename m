From: "SkamDart" <SkamDart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] faiss: optional builds for C API and shared libraries
Date: Wed, 17 Dec 2025 06:33:35 +0000
Message-ID: <466688.c3663869631@nixpkgs.nixlore.dev>
In-Reply-To: <466688@nixpkgs.nixlore.dev>
References: <466688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466688#issuecomment-3663869631
X-GitHub-Login: SkamDart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
nix build .#colmap
error: derivation '/nix/store/7rd45a72px7crdkg94ywdwgk54m2pzvx-colmap-unstable-3.12.5-openimageio.drv' specifies a sandbox profile, but this is only allowed when 'sandbox' is 'relaxed'

nix build .#colmap --option sandbox relaxed --print-out-paths 
/nix/store/n1vj6l9pms0hi3ai5n0kifir7llnc6ja-colmap-unstable-3.12.5-openimageio
```
