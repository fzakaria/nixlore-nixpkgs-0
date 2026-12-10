From: "NyanCatForEver" <NyanCatForEver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] numworks-udev-rules: unstable-2020-08-31 -> 0-unstable-2026-12-06
Date: Thu, 10 Dec 2026 19:52:47 +0000
Message-ID: <599502.rc4878287689@nixpkgs.nixlore.dev>
In-Reply-To: <599502.rc4877694666@nixpkgs.nixlore.dev>
References: <599502@nixpkgs.nixlore.dev> <599502.rc4877694666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599502#discussion_r4878287689
X-GitHub-Login: NyanCatForEver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/numworks-udev-rules/update.sh b/pkgs/by-name/nu/numworks-udev-rules/update.sh
> @@ -1,3 +1,3 @@
>  #!/bin/sh
>  
> -wget -O 50-numworks-calculator.rules "https://workshop.numworks.com/files/drivers/linux/50-numworks-calculator.rules"
> +wget -O 50-numworks-calculator.rules "https://cdn.numworks.com/7f1677ec/50-numworks-calculator.rules"

I don't know honestly, I suspect it's a fixed URL, but the old URL is dead anyway. Do you think the update script should be removed in that case?
