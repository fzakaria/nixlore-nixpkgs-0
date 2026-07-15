From: "c2fc2f" <c2fc2f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] electron_43: init at 43.1.0, electron-{bin,chromedriver}: drop x86_64-darwin support
Date: Wed, 15 Jul 2026 06:24:57 +0000
Message-ID: <537831.rc3584945450@nixpkgs.nixlore.dev>
In-Reply-To: <537831.patch.c636aab378b3@nixpkgs.nixlore.dev>
References: <537831@nixpkgs.nixlore.dev> <537831.patch.c636aab378b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537831#discussion_r3584945450
X-GitHub-Login: c2fc2f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
> @@ -42,5 +42,16 @@
> [...]
> +    },
> +    "43": {
> +        "hashes": {
> +            "aarch64-darwin": "733c8fd5b80e761739cc776c1c6777115bd39cf86d825e895d996734ee3f3515",
> +            "aarch64-linux": "7bdc6d18aafb3aa434374998bbfccdd2087b9495745dd134c06e5f74eafa95d5",
> +            "armv7l-linux": "77a395bb4f4046fb43de81e9eac4b3f5d7d0f5911f2262bcd110bfe2ad1f3076",
> +            "headers": "1xqgvsj7pq2j5yvg0yxa4l5l276dmj9zlpxmvy2g993bdypxj8zi",
> +            "x86_64-darwin": "1450a8af80b7d4c66a4b85779090ce80e1e1b52dacef5dd89322a10b07fe4848",

We might need to remove `x86_64-darwin` because of https://github.com/NixOS/nixpkgs/pull/541145
