From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-06-27
Date: Tue, 30 Jun 2026 10:07:31 +0000
Message-ID: <535855.c4842204777@nixpkgs.nixlore.dev>
In-Reply-To: <535855@nixpkgs.nixlore.dev>
References: <535855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535855#issuecomment-4842204777
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] broken linking of some packages on drawin, e.g. `pango` or `vim`
  https://hydra.nixos.org/build/333587354#tabs-buildsteps
  https://hydra.nixos.org/build/333440658#tabs-buildsteps
  Several thousand jobs seem affected, transitively.
  
  https://github.com/NixOS/nixpkgs/pull/537038
