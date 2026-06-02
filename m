From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multi-scrobbler: init at 0.15.0
Date: Tue, 02 Jun 2026 18:41:07 +0000
Message-ID: <519119.rc3343601595@nixpkgs.nixlore.dev>
In-Reply-To: <519119.rc3343540020@nixpkgs.nixlore.dev>
References: <519119@nixpkgs.nixlore.dev> <519119.rc3343540020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519119#discussion_r3343601595
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multi-scrobbler/package.nix b/pkgs/by-name/mu/multi-scrobbler/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +buildNpmPackage (finalAttrs: {
> +  pname = "multi-scrobbler";
> +  version = "0.13.3";
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "FoxxMD";
> +    repo = finalAttrs.pname;

Yes in the time I have been away I have learned my lesson. So juicy though... 😋
