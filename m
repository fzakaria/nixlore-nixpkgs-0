From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typesense: 29.0 -> 30.2; python3Packages.typesense: 1.3.0 -> 2.0.0
Date: Mon, 30 Mar 2026 09:28:30 +0000
Message-ID: <503394.rc3008607308@nixpkgs.nixlore.dev>
In-Reply-To: <503394.patch.5f00f710c1b2@nixpkgs.nixlore.dev>
References: <503394@nixpkgs.nixlore.dev> <503394.patch.5f00f710c1b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503394#discussion_r3008607308
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typesense/0003-tests-fix-endpoint-path.patch b/pkgs/development/python-modules/typesense/0003-tests-fix-endpoint-path.patch
> @@ -0,0 +1,170 @@
> +From 4bd4350d6978fe7846b3af827c2a02de416b052f Mon Sep 17 00:00:00 2001
> +From: phanirithvij <phanirithvij2000@gmail.com>
> +Date: Wed, 25 Mar 2026 19:02:46 +0530
> +Subject: [PATCH 3/5] tests fix endpoint path

What does this fix, exactly? `_endpoint_path` was a function but now it isn't?
