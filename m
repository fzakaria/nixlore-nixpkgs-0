From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib-networking: enable structuredAttrs
Date: Mon, 30 Nov 2026 14:07:16 +0000
Message-ID: <595502.r6113635058@nixpkgs.nixlore.dev>
In-Reply-To: <595502@nixpkgs.nixlore.dev>
References: <595502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595502#pullrequestreview-6113635058
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- After rebasing on the merge base between `master` and `staging` (2d40707b43a876a85806defc462b1059cf65e96f at the time of writing):
  - Verified that `glib-networking` builds on all 3 major platforms
  - Verified that `glib-networking.tests` build on `x86_64-linux` and `aarch64-linux`
  - Verified CA hash equality for all build outputs on `x86_64-linux`

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>
