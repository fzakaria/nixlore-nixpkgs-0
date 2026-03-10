From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shinestacker: init at 1.16.2
Date: Tue, 10 Mar 2026 03:10:13 +0000
Message-ID: <498415.rc2909057522@nixpkgs.nixlore.dev>
In-Reply-To: <498415.rc2909031780@nixpkgs.nixlore.dev>
References: <498415@nixpkgs.nixlore.dev> <498415.rc2909031780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498415#discussion_r2909057522
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imagecodecs/default.nix b/pkgs/development/python-modules/imagecodecs/default.nix
> @@ -40,7 +40,7 @@ buildPythonPackage rec {
>      owner = "cgohlke";
>      repo = "imagecodecs";
>      tag = "v${version}";
> -    hash = "sha256-1q1CF6kIWQEcKRa+ah/MVlSZg8524bn/UbRn3IF6M6I=";
> +    hash = "sha256-UOyhTzejLJ1HnwHtvFe9Mo8nxOkLNANnJL2z/SSRjXs=";

Yes, but ShineStacker will fail without the latest imagecodecs version.
