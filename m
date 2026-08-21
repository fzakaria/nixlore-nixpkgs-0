From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lookout: init at 0.3.11
Date: Fri, 21 Aug 2026 20:31:59 +0000
Message-ID: <553214.rc3833508839@nixpkgs.nixlore.dev>
In-Reply-To: <553214.r4997214212@nixpkgs.nixlore.dev>
References: <553214@nixpkgs.nixlore.dev> <553214.r4997214212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553214#discussion_r3833508839
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lookout/patches/05-neutralize-beforeBuild.patch b/pkgs/by-name/lo/lookout/patches/05-neutralize-beforeBuild.patch

Can't we drop the line entirely? Also that can be done via substituteInPlace
