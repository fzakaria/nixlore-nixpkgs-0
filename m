From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: bcachefs-tools
Date: Tue, 04 Nov 2025 10:22:57 +0000
Message-ID: <458071.c3485134556@nixpkgs.nixlore.dev>
In-Reply-To: <458071@nixpkgs.nixlore.dev>
References: <458071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458071#issuecomment-3485134556
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This `XXX` padding is normally added by `patchelf --shrink-rpath` (https://github.com/NixOS/patchelf/blob/master/src/patchelf.cc#L1711) - so the question becomes: why didn't patchelf remove the reference in my rebuild?
