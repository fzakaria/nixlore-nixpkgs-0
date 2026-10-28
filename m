From: "silikeite" <silikeite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patchelf: Launching any JACK clients cause segmentation faults. (originally filed as pipewire)
Date: Wed, 28 Oct 2026 07:38:52 +0000
Message-ID: <579810.c6463451041@nixpkgs.nixlore.dev>
In-Reply-To: <579810@nixpkgs.nixlore.dev>
References: <579810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579810#issuecomment-6463451041
X-GitHub-Login: silikeite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Pianoteq case is actually pretty interesting for this because zero recompilation occurs.

Software has stayed at the same version (9.2.5) for this entire debacle, and the only thing that has changed is the Nix package wrapper.

Interestingly, steam-run fails when running the Pianoteq binary - unless I install the older version of the package using the older nixpkgs trick  then it works.

Would having mixed older/newer unstable packages installed affect what libraries or versions thereof steam-run (or nix-ld in general) has?
