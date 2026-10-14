From: "mschuwalow" <mschuwalow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-kyodialog: 9.4 -> 10.1
Date: Wed, 14 Oct 2026 08:59:07 +0000
Message-ID: <526756.rc4268751096@nixpkgs.nixlore.dev>
In-Reply-To: <526756.rc4260659330@nixpkgs.nixlore.dev>
References: <526756@nixpkgs.nixlore.dev> <526756.rc4260659330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526756#discussion_r4268751096
X-GitHub-Login: mschuwalow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-kyodialog/update.sh b/pkgs/by-name/cu/cups-kyodialog/update.sh
> @@ -0,0 +1,177 @@
> [...]
> +    --data "force_get=1" \
> +    "https://web.archive.org/save/"
> +)
> +
> +# Anonymous Save Page Now returns an HTML page containing the job ID in
> +# a JavaScript call:
> +#
> +#   spn.watchJob("spn2-...", ...)

Good point. Let me try some one of the wayback clis we have and see whether that works better
