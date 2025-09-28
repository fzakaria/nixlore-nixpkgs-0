From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-c-common: remove setup-hook
Date: Sun, 28 Sep 2025 19:20:04 +0000
Message-ID: <445856.rc2386288079@nixpkgs.nixlore.dev>
In-Reply-To: <445856.patch.ff674e85c00c@nixpkgs.nixlore.dev>
References: <445856@nixpkgs.nixlore.dev> <445856.patch.ff674e85c00c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445856#discussion_r2386288079
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/redirects.json b/doc/redirects.json
> @@ -2324,9 +2324,6 @@
>    "setup-hook-autopatchelfhook": [
>      "index.html#setup-hook-autopatchelfhook"
>    ],
> -  "aws-c-common": [
> -    "index.html#aws-c-common"
> -  ],

This shouldn't be removed outright; there should be a replacement title where this anchor points to as a redirect.
