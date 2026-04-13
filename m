From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/: fix various tests after #500271's dovecot changes
Date: Mon, 13 Apr 2026 16:13:14 +0000
Message-ID: <509499.c4237905900@nixpkgs.nixlore.dev>
In-Reply-To: <509499@nixpkgs.nixlore.dev>
References: <509499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509499#issuecomment-4237905900
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, while `nixosTests.gitlab.gitlab` evals now, it still fails to build (for me), so `nixos-unstable` would remain blocked anyway.  Given that we get packages built from a different jobset regardless of this PR, I don't feel like hurrying with the merge.
> unit "gitlab-mailroom.service" reached state "failed"

/cc this test's maintainers: @yayayayaka
