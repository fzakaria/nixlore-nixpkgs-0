From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonotic, xonotic-data: move to by-name
Date: Thu, 12 Nov 2026 23:32:53 +0000
Message-ID: <581698.rc4557742699@nixpkgs.nixlore.dev>
In-Reply-To: <581698.rc4492553978@nixpkgs.nixlore.dev>
References: <581698@nixpkgs.nixlore.dev> <581698.rc4492553978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581698#discussion_r4557742699
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xo/xonotic-data/package.nix b/pkgs/by-name/xo/xonotic-data/package.nix
> @@ -0,0 +1,17 @@
> +{
> +  fetchzip,
> +  xonotic,
> +}:
> +
> +fetchzip {
> +  name = "xonotic-data";
> +  url = "https://dl.xonotic.org/xonotic-${xonotic.version}.zip";

Thank you for the detailed feedback, I had my questions about that part. All options considered, I will go with your suggestion. :) Changes applied!
