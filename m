From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bandcamp-dl: init at 0.0.17
Date: Mon, 16 Mar 2026 16:44:39 +0000
Message-ID: <466547.rc2941612226@nixpkgs.nixlore.dev>
In-Reply-To: <466547.rc2940482656@nixpkgs.nixlore.dev>
References: <466547@nixpkgs.nixlore.dev> <466547.rc2940482656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466547#discussion_r2941612226
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bandcamp-dl/package.nix b/pkgs/by-name/ba/bandcamp-dl/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +      src = fetchFromGitHub {
> +        owner = "mozilla";
> +        repo = "unicode-slugify";
> +        rev = "74d175dd4c9d21b1586842a3909118c7ec58f4ce";
> +        hash = "sha256-m67ZvXr/iDOWL8UcRbKGWIw+zvV1WCUjMc3Y2hvzY0E=";
> +      };
> +
> +      propagatedBuildInputs = with python3Packages; [

OK, LGTM then. Maybe add comment near unicode-slugify that upstream unmaintned so people know why we don't move it to separate file
