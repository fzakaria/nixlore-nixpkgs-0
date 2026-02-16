From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-02-08
Date: Mon, 16 Feb 2026 10:12:04 +0000
Message-ID: <488406.c3907590571@nixpkgs.nixlore.dev>
In-Reply-To: <488406@nixpkgs.nixlore.dev>
References: <488406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488406#issuecomment-3907590571
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [ ] `python3Packages.msrest` fails some tests now, apparently on all version+platform combinations
  (report says that only about a hundred jobs depend on this, though)
  https://hydra.nixos.org/build/321861704/nixlog/1/tail
  I can reproduce the issue.
  maintainers: @bendlas @mwilsoncoding
