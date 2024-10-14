From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] Qubes packages (Its alive!)
Date: Mon, 14 Oct 2024 15:34:16 +0000
Message-ID: <341215.rc1799729164@nixpkgs.nixlore.dev>
In-Reply-To: <341215.rc1779737665@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev> <341215.rc1779737665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215#discussion_r1799729164
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qubes-core-admin/0005-fix-data_percent-might-be-empty.patch b/pkgs/development/python-modules/qubes-core-admin/0005-fix-data_percent-might-be-empty.patch
> @@ -0,0 +1,56 @@
> +From 3d56e8b0f177f98914cecbe0d45afefa22c952ec Mon Sep 17 00:00:00 2001
> +From: Yaroslav Bolyukin <iam@lach.pw>
> +Date: Mon, 16 Sep 2024 18:54:21 +0200
> +Subject: [PATCH 5/6] fix: data_percent might be empty

This patch doesn't work well.
Resulting errors might be not good, but I think it can be solved with better documentation/error message clarificatios.
