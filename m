From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-kyodialog: 9.4 -> 10.1
Date: Tue, 13 Oct 2026 15:30:44 +0000
Message-ID: <526756.rc4260655042@nixpkgs.nixlore.dev>
In-Reply-To: <526756.patch.0bdf3b4dc5e5@nixpkgs.nixlore.dev>
References: <526756@nixpkgs.nixlore.dev> <526756.patch.0bdf3b4dc5e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526756#discussion_r4260655042
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-kyodialog/update.sh b/pkgs/by-name/cu/cups-kyodialog/update.sh
> @@ -0,0 +1,177 @@
> [...]
> +
> +live_url="https://www.kyoceradocumentsolutions.us${new_link}"
> +
> +# Kyocera's own link isn't reproducible: its filename's embedded date
> +# has stayed "20240521" across at least two different real releases
> +# (9.4 and 10.1 both), so the same URL can silently serve different
> +# content on a later rebuild. Pin an immutable Wayback Machine snapshot
> +# as the sole src instead.

```suggestion
```
