From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3*Packages.cfn-lint
Date: Tue, 26 Aug 2025 06:25:34 +0000
Message-ID: <432354.c3222790475@nixpkgs.nixlore.dev>
In-Reply-To: <432354@nixpkgs.nixlore.dev>
References: <432354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432354#issuecomment-3222790475
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly, I don't understand what's even the point of this check.  There's no nodejs in the closure.  And [the upstream fix](https://github.com/aws-cloudformation/cfn-lint/pull/4208/files) seems to change just some test-only template to upgrade the nodejs version in the test.

Anyway, patch for 25.05 staged in 1a96a3293b679df76894459649d7a890417cf6f8
