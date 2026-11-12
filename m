From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ensure-wrapper-integrity: why it applies to pkgs.writeShellApplication??
Date: Thu, 12 Nov 2026 09:18:33 +0000
Message-ID: <587047.c6819674278@nixpkgs.nixlore.dev>
In-Reply-To: <587047@nixpkgs.nixlore.dev>
References: <587047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587047#issuecomment-6819674278
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, this is awful. This means anyone and anything has basically root on your system, just from that suid wrapper and using `$BASH_ENV`. This is the exact thing the check is meant to protect against.
