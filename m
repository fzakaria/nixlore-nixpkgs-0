From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: trilium-server: segfault
Date: Sat, 31 Oct 2026 11:40:58 +0000
Message-ID: <581349.c6542896422@nixpkgs.nixlore.dev>
In-Reply-To: <581349@nixpkgs.nixlore.dev>
References: <581349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581349#issuecomment-6542896422
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably same cause as https://github.com/NixOS/nixpkgs/issues/579143, tracked in https://github.com/NixOS/nixpkgs/issues/577387.
We could probably patch in a workaround downgrade but maybe it's better to wait for the fixed `patchelf` to come.

cc. @FliegendeWurst
