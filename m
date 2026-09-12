From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cachix on (aarch64-)darwin
Date: Sat, 12 Sep 2026 10:56:46 +0000
Message-ID: <562481.c5645453881@nixpkgs.nixlore.dev>
In-Reply-To: <562481@nixpkgs.nixlore.dev>
References: <562481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562481#issuecomment-5645453881
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So we just `doCheck = !stdenv.hostPlatform.isDarwin;` ?
