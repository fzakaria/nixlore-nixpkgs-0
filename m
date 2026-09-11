From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssimulacra2: fix linux intel build
Date: Fri, 11 Sep 2026 10:07:18 +0000
Message-ID: <520276.c5632862981@nixpkgs.nixlore.dev>
In-Reply-To: <520276@nixpkgs.nixlore.dev>
References: <520276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520276#issuecomment-5632862981
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This kind of override will be fragile over longer term, e.g.
- [ ] it broken now https://hydra.nixos.org/build/345060850
  as a part of PR https://github.com/NixOS/nixpkgs/pull/560469
