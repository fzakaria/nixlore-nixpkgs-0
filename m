From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: fix SIGHUP in certain flaky tests
Date: Mon, 02 Mar 2026 22:24:13 +0000
Message-ID: <495372.r3879016003@nixpkgs.nixlore.dev>
In-Reply-To: <495372@nixpkgs.nixlore.dev>
References: <495372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495372#pullrequestreview-3879016003
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

fixes coreutils build, including `coreutils.override { singleBinary = true; }`, `coreutils.override { singleBinary = "shebangs"; }`

Reviewed-by: uninsane <uninsane@users.noreply.github.com>
