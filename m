From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next-26.11 iteration 1 - 2026-11-25
Date: Mon, 30 Nov 2026 05:35:18 +0000
Message-ID: <592855.c7269809996@nixpkgs.nixlore.dev>
In-Reply-To: <592855@nixpkgs.nixlore.dev>
References: <592855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592855#issuecomment-7269809996
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `python3Packages.llm` regressed some test
  https://hydra.nixos.org/build/355675908/step/4/log/tail
  Maintainers: @aldoborrero @mccartykim @philiptaron
  Should be solved by a backport of PR https://github.com/NixOS/nixpkgs/pull/595701
