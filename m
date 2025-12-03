From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.librespeed-cli broken
Date: Wed, 03 Dec 2025 14:34:23 +0000
Message-ID: <467500.c3607162259@nixpkgs.nixlore.dev>
In-Reply-To: <467500@nixpkgs.nixlore.dev>
References: <467500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467500#issuecomment-3607162259
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You get this error when a package is explicitly marked as 'broken', so this is already 'known'.

In this case it was marked as broken in https://github.com/NixOS/nixpkgs/pull/408831 but I don't see an issue to track fixing it on Darwin (assuming upstream supports this).

You opened this issue in the nixos-search repo, but it's an issue in nixpkgs. I'll move it there.
