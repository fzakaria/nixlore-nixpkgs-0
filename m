From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apptainer: run container meets unknown userid
Date: Fri, 01 Aug 2025 13:54:26 +0000
Message-ID: <429302.c3144675535@nixpkgs.nixlore.dev>
In-Reply-To: <429302@nixpkgs.nixlore.dev>
References: <429302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429302#issuecomment-3144675535
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for reporting and detailed reproduction steps.

Does the error occur in the shell set up with `nix shell github:NixOS/nixpkgs/nixos-unstable#{apptainer,sssd}`?

Does it occur with the SUID-ed apptainer (installed via NixOS configuration)?
