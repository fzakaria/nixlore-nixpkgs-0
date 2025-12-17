From: "SkamDart" <SkamDart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] faiss: optional builds for C API and shared libraries
Date: Wed, 17 Dec 2025 06:38:26 +0000
Message-ID: <466688.c3663881445@nixpkgs.nixlore.dev>
In-Reply-To: <466688@nixpkgs.nixlore.dev>
References: <466688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466688#issuecomment-3663881445
X-GitHub-Login: SkamDart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
$ nix build .#python313Packages.autofaiss.dist --print-out-paths 
/nix/store/6hpj3wbishragnn6adp6x9z4a5756s5j-python3.13-autofaiss-2.18.0-dist

$ nix build .#python312Packages.autofaiss --print-out-paths 
/nix/store/bd069m3xaaqxm3ks0n1djsiwawmglb8w-python3.12-autofaiss-2.18.0
```
