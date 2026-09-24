From: "linusemr618" <linusemr618@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.9.0
Date: Thu, 24 Sep 2026 13:03:48 +0000
Message-ID: <557198.rc4093905444@nixpkgs.nixlore.dev>
In-Reply-To: <557198.rc4020955058@nixpkgs.nixlore.dev>
References: <557198@nixpkgs.nixlore.dev> <557198.rc4020955058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557198#discussion_r4093905444
X-GitHub-Login: linusemr618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-drive-cli/package.nix b/pkgs/by-name/pr/proton-drive-cli/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +  libsecret,
> +  glib,
> +}:
> +let
> +  # Visit https://github.com/ProtonDriveApps/sdk/tags to find the versions.
> +  # The additional bun dependencies can be found in client/js/package.json.
> +  jsVersion = "0.21.0";
> +  bunAddPkgs = "'@xmldom/xmldom@^0.9.10' 'exifreader@^4.39.1'";

> Wouldn't it be better to create a patch for it then?

Done. If you have any suggested changes, let me know.

> How did you come to this conclusion? It think it's best to investigate _why_ it's happening.

Since I added the patch a few days ago, I did not have a hash change. But if it happens again, I will try to find the root causes.

> I'd also document this thread, since future contributors will likely not look back at this.

I wrote an explaining comment.
