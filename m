From: "evan-goode" <evan-goode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: processing: 3D sketch can no longer run on x86_64-linux
Date: Sat, 21 Mar 2026 16:28:27 +0000
Message-ID: <501949.c4103671516@nixpkgs.nixlore.dev>
In-Reply-To: <501949@nixpkgs.nixlore.dev>
References: <501949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501949#issuecomment-4103671516
X-GitHub-Login: evan-goode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting, I can reproduce this on a NixOS 25.11 system running processing from latest nixpkgs master (3fa46ee820becf1d416b14dfd8f6ae11b0abee53) . I initially thought this might be a problem with a mismatched graphics stack, but https://github.com/nix-community/nixGL does not seem to help.

3D sketches worked on the nixpkgs commit (d3d4c0ec0a4fc706ea2c03d2a859e1fbb2869564) right before https://github.com/NixOS/nixpkgs/pull/466611. We may have missed testing 3D sketches before merging it. I'll investigate further.
