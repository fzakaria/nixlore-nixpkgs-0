From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-maven: use pname and version
Date: Wed, 19 Nov 2025 12:16:28 +0000
Message-ID: <452050.c3552387457@nixpkgs.nixlore.dev>
In-Reply-To: <452050@nixpkgs.nixlore.dev>
References: <452050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452050#issuecomment-3552387457
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke Apache tika

```
error: hash mismatch in fixed-output derivation '/nix/store/941axnywd5y0y20jqws0733vrzjap1kx-maven-deps-tika-2.9.3.drv':
         specified: sha256-OTd51n6SSlFziqvvHmfyMAyQRwIzsHxFGuJ62zlX1Ec=
            got:    sha256-ZlGOxVXU63AKzfWeOLGPa2l8v+Rv8Bzr4H/Er62cxk8=
```
