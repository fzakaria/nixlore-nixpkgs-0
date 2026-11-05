From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-10-29
Date: Thu, 05 Nov 2026 06:05:38 +0000
Message-ID: <580394.c6651051083@nixpkgs.nixlore.dev>
In-Reply-To: <580394@nixpkgs.nixlore.dev>
References: <580394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580394#issuecomment-6651051083
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Channel blockers:
- [x] `devenv` doesn't build on darwin
  https://hydra.nixos.org/build/351944440/step/3/log/tail
  Maintainers: @domenkozar @sandydoo @ap-1
- [x] `darwin.linux-builder` won't even evaluate
  https://hydra.nixos.org/job/nixpkgs/staging-next/darwin.linux-builder.aarch64-darwin (no nice log)
  Maintainers: @booxter
  It's pulling `virtiofsd` (again?) which isn't meant for darwin.
