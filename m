From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next-26.05 iteration 1 - 2026-06-06
Date: Tue, 16 Jun 2026 05:40:57 +0000
Message-ID: <528906.c4715350720@nixpkgs.nixlore.dev>
In-Reply-To: <528906@nixpkgs.nixlore.dev>
References: <528906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528906#issuecomment-4715350720
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `python3Packages.cfn-lint` fails some tests
  https://hydra.nixos.org/build/331245006/nixlog/2/tail
  (all platforms, both Python versions)
  It blocks hundreds of jobs, maybe something like a thousand.
  There's no .meta.maintainers.
  Updating (even a bit) seems hard, as it starts to require high versions of various dependencies which we do not have ([upstream](https://github.com/aws-cloudformation/cfn-lint/releases) is running dependabot).
