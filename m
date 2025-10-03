From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2025-09-21
Date: Fri, 03 Oct 2025 09:40:16 +0000
Message-ID: <444862.c3364997904@nixpkgs.nixlore.dev>
In-Reply-To: <444862@nixpkgs.nixlore.dev>
References: <444862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444862#issuecomment-3364997904
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] all `stdenvBootstrapTools.*` broke
  I see at least three different error messages among them.
  https://hydra.nixos.org/job/nixpkgs/staging-next/unstable#tabs-constituents
  
  At least part of this was caused by PIE:
  https://github.com/NixOS/nixpkgs/pull/439314#issuecomment-3365362793
