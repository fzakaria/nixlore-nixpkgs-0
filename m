From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk3: fall back to packaged schemas for internal settings
Date: Fri, 04 Sep 2026 22:37:23 +0000
Message-ID: <507455.rc3938320754@nixpkgs.nixlore.dev>
In-Reply-To: <507455.rc3923098342@nixpkgs.nixlore.dev>
References: <507455@nixpkgs.nixlore.dev> <507455.rc3923098342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507455#discussion_r3938320754
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/make-hardcode-gsettings-patch/fixtures/example-project-patched-default-first/main.c b/pkgs/test/make-hardcode-gsettings-patch/fixtures/example-project-patched-default-first/main.c
> @@ -0,0 +1,183 @@
> +#include <gio/gio.h>

https://github.com/NixOS/nixpkgs/blob/a26b89f170c3fbcc2ceda97a912fe60d47691bf8/pkgs/test/make-hardcode-gsettings-patch/fixtures/example-project-patched/main.c#L1-L2

I created it from this sibling fixture and adjusted it to the default-first output.
