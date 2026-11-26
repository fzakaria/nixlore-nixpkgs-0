From: "friedow" <friedow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.weasyprint: 69.0 -> 70.0
Date: Thu, 26 Nov 2026 09:06:45 +0000
Message-ID: <587647.rc4705998622@nixpkgs.nixlore.dev>
In-Reply-To: <587647.rc4655942760@nixpkgs.nixlore.dev>
References: <587647@nixpkgs.nixlore.dev> <587647.rc4655942760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587647#discussion_r4705998622
X-GitHub-Login: friedow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/weasyprint/library-paths.patch b/pkgs/development/python-modules/weasyprint/library-paths.patch

We did that for the last few updates but it constantly breaks the auto update because the patch does not apply cleanly. This is the reason why I ported this to `substituteInPlace`.
