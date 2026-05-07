From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcap: 2.77 -> 2.78
Date: Thu, 07 May 2026 17:21:39 +0000
Message-ID: <517737.r4246219338@nixpkgs.nixlore.dev>
In-Reply-To: <517737@nixpkgs.nixlore.dev>
References: <517737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517737#pullrequestreview-4246219338
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

built:
- `libcap`
- `pkgsCross.aarch64-multiplatform.libcap`
- `pkgsMusl.libcap`
- `pkgsStatic.libcap`

has all the same outputs/files and deps as the previous version. ElvishJerricco's patch did indeed make it into this release 👍

Reviewed-by: uninsane <uninsane@users.noreply.github.com>
