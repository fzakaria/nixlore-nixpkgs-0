From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildstream-plugins-community: init at 2.3.3
Date: Thu, 07 May 2026 18:11:39 +0000
Message-ID: <510072.rc3203729879@nixpkgs.nixlore.dev>
In-Reply-To: <510072.rc3198185242@nixpkgs.nixlore.dev>
References: <510072@nixpkgs.nixlore.dev> <510072.rc3198185242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510072#discussion_r3203729879
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/buildstream-plugins-community/default.nix b/pkgs/development/python-modules/buildstream-plugins-community/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +buildPythonPackage (finalAttrs: {
> +  pname = "buildstream-plugins-community";
> +  version = "2.3.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitLab {
> +    owner = "buildstream";
> +    repo = finalAttrs.pname;

Thanks, didn't know this was an anti-pattern.
