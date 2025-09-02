From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kclvm: fix build
Date: Tue, 02 Sep 2025 22:26:59 +0000
Message-ID: <439686.rc2317312770@nixpkgs.nixlore.dev>
In-Reply-To: <439686.rc2316958385@nixpkgs.nixlore.dev>
References: <439686@nixpkgs.nixlore.dev> <439686.rc2316958385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439686#discussion_r2317312770
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kclvm/fix-build.patch b/pkgs/by-name/kc/kclvm/fix-build.patch

Turns out that vendoring Cargo.lock is bigger.
