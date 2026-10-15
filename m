From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] borgbackup: fix build with __structuredAttrs
Date: Thu, 15 Oct 2026 16:34:52 +0000
Message-ID: <573482.r5536589230@nixpkgs.nixlore.dev>
In-Reply-To: <573482@nixpkgs.nixlore.dev>
References: <573482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573482#pullrequestreview-5536589230
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that the package builds on `x86_64-linux`
- Verified that `nixosTests.borgbackup` builds on `x86_64-linux`
- Verified basic functionality of the `borg` binary by following the [quickstart](https://borgbackup.readthedocs.io/en/1.4-maint/quickstart.html) on `x86_64-linux`

Reviewed-by: thunze <thunze@users.noreply.github.com>
