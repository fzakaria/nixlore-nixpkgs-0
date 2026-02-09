From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] collabora-desktop: init at 25.04.9.2-2
Date: Mon, 09 Feb 2026 14:54:40 +0000
Message-ID: <485564.rc2783092499@nixpkgs.nixlore.dev>
In-Reply-To: <485564@nixpkgs.nixlore.dev>
References: <485564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485564#discussion_r2783092499
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/skip-broken-tests-without-tdf160386.patch b/pkgs/applications/office/libreoffice/skip-broken-tests-without-tdf160386.patch
> @@ -0,0 +1,195 @@
> +NOTE(phanirithvij):
> +This is a temporary duplicated patch of the full libreoffice tests patch meant only for
> +`libreoffice-collabora` and needs to be removed the next time `libreoffice` is updated.
> +Differnce from skip-broken-tests.patch is removal of tdf160386.svg diff
> +

Same for this patch file. (avoids a rebuild of `libreoffice` drv)
