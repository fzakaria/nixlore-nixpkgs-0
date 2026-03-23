From: "tmuehlbacher" <tmuehlbacher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libldac-dec: fix decoder initialization failure
Date: Mon, 23 Mar 2026 22:27:05 +0000
Message-ID: <502690.c4114117431@nixpkgs.nixlore.dev>
In-Reply-To: <502690@nixpkgs.nixlore.dev>
References: <502690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502690#issuecomment-4114117431
X-GitHub-Login: tmuehlbacher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for looking into this and fixing it but honestly what even is this upstream repo? i do feel suspect about this in terms of provenance/supply chain. is there any chance to instead use the libldac from the android google source releases?

no other distro seems to package this particular repo, some do package the second ldac impl (decoder only?) that we also have for pipewire.

Debian has minisoong or microsoong so they can actually use the android upstream source, which seems more trustworthy to me but would be most work.

what is even the necessity of LDAC decoding for bluetooth audio? do any headsets encode microphone audio using LDAC?
