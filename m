From: "hannesm" <hannesm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dnsvizor: init at 0-unstable-2026-09-12
Date: Fri, 06 Nov 2026 08:23:42 +0000
Message-ID: <559923.rc4490430052@nixpkgs.nixlore.dev>
In-Reply-To: <559923.rc3981227729@nixpkgs.nixlore.dev>
References: <559923@nixpkgs.nixlore.dev> <559923.rc3981227729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559923#discussion_r4490430052
X-GitHub-Login: hannesm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dnsvizor/package.nix b/pkgs/by-name/dn/dnsvizor/package.nix
> @@ -0,0 +1,171 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "dnsvizor";
> +  version = "0-unstable-2026-08-07";
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {

just to be clear, indeed we host it on git.robur.coop as the main repo, but we have synchronization hooks in place to push each commit and branch to github. we also (still) use the github issue tracker (our forgejo is not open for account creation due to too much work/spam).
