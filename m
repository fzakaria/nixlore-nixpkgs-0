From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk3: fall back to packaged schemas for internal settings
Date: Thu, 03 Sep 2026 09:30:31 +0000
Message-ID: <507455.rc3923098342@nixpkgs.nixlore.dev>
In-Reply-To: <507455.patch.25da59fe711d@nixpkgs.nixlore.dev>
References: <507455@nixpkgs.nixlore.dev> <507455.patch.25da59fe711d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507455#discussion_r3923098342
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/make-hardcode-gsettings-patch/fixtures/example-project-patched-default-first/main.c b/pkgs/test/make-hardcode-gsettings-patch/fixtures/example-project-patched-default-first/main.c
> @@ -0,0 +1,183 @@
> +#include <gio/gio.h>

Where is this code borrowed from? Another one of the sibling examples? Could maybe deserve a comment.
