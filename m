From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbit-manage: init at 4.6.5
Date: Wed, 07 Jan 2026 08:18:46 +0000
Message-ID: <466747.rc2667478672@nixpkgs.nixlore.dev>
In-Reply-To: <466747.r3633797018@nixpkgs.nixlore.dev>
References: <466747@nixpkgs.nixlore.dev> <466747.r3633797018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466747#discussion_r2667478672
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qb/qbit_manage/bencodepy.patch b/pkgs/by-name/qb/qbit_manage/bencodepy.patch

Nit: this patch can also be fetched with `fetchpatch`, so we don't need to store the patch in tree. But since this is such a small temporary patch it doesn't really matter all that much :).
