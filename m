From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next-25.05 iteration 5 - 2025-10-22
Date: Thu, 30 Oct 2025 11:39:05 +0000
Message-ID: <454871.c3467575957@nixpkgs.nixlore.dev>
In-Reply-To: <454871@nixpkgs.nixlore.dev>
References: <454871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454871#issuecomment-3467575957
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej (.meta.maintainers): any idea what to do about this build?
- [x] `nixDependencies.aws-sdk-cpp.x86_64-darwin`
https://hydra.nixos.org/build/311151442#tabs-buildsteps
As Nix depends on it, it's pretty important even though failing on x86_64-darwin only.

  Uh, succeeded after at least 5 retries, so I'm ticking it but it's pretty annoying.
