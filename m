From: "silikeite" <silikeite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patchelf: Launching any JACK clients cause segmentation faults. (originally filed as pipewire)
Date: Tue, 27 Oct 2026 22:17:28 +0000
Message-ID: <579810.c6454977606@nixpkgs.nixlore.dev>
In-Reply-To: <579810@nixpkgs.nixlore.dev>
References: <579810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579810#issuecomment-6454977606
X-GitHub-Login: silikeite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: Tested rolling back pipewire and wireplumber to the latest known working hash (pipewire version 1.6.8 vs 1.6.9) so the problem might be bigger than pipewire itself. 

Something might be broken somewhere else in the stack but again only JACK clients are broken.
