From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ld64: 954.16 -> 956.6
Date: Sun, 19 Apr 2026 13:37:26 +0000
Message-ID: <510469.rc3106908684@nixpkgs.nixlore.dev>
In-Reply-To: <510469.rc3106859400@nixpkgs.nixlore.dev>
References: <510469@nixpkgs.nixlore.dev> <510469.rc3106859400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510469#discussion_r3106908684
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/patches/0019-Deduplicate-RPATH-entries.patch b/pkgs/by-name/ld/ld64/patches/0019-Deduplicate-RPATH-entries.patch
> @@ -0,0 +1,72 @@
> +From 19919df4055361b5c24458766754dbe01b67df69 Mon Sep 17 00:00:00 2001
> +From: Ben Simms <ben@bensimms.moe>
> +Date: Wed, 15 Apr 2026 21:53:24 -0400
> +Subject: [PATCH] Deduplicate RPATH entries
> +
> +This is required for MacOS 15.4 and above, which rejects loading
> +libraries with duplicate RPATH entries

It broke Emacs native compilation. I don’t know how it was worked around or resolved. Maybe it’s just disabled for now. A PR was opened against my repo (see: https://github.com/reckenrode/ld64/pull/1), but it never made its way back here until this PR.
