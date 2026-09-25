From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-09-23
Date: Fri, 25 Sep 2026 04:55:33 +0000
Message-ID: <566094.c5826982819@nixpkgs.nixlore.dev>
In-Reply-To: <566094@nixpkgs.nixlore.dev>
References: <566094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566094#issuecomment-5826982819
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [ ] `folly` fails a test now, reproducibly
  https://hydra.nixos.org/build/346569876/step/6/log/tail
  (and [update to 2026.09.14.00](https://github.com/NixOS/nixpkgs/pull/553247#event-31159216151) would not change that)
  Maintainers: @pierreis @emilazy @techknowlogick @lf-
  https://github.com/NixOS/nixpkgs/pull/567521
