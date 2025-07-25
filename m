From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.s390x.hello
Date: Fri, 25 Jul 2025 12:36:29 +0000
Message-ID: <428260.c3117626582@nixpkgs.nixlore.dev>
In-Reply-To: <428260@nixpkgs.nixlore.dev>
References: <428260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428260#issuecomment-3117626582
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Glancing at https://hydra.nixos.org/job/nixpkgs/cross-trunk/bootstrapTools.s390x-unknown-linux-gnu.build it's a recent regression after 2025-05-16. Let's see what bisect says before looking into it more.
