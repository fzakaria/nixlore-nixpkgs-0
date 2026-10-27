From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam-insults: init at unstable-2025-12-19
Date: Tue, 27 Oct 2026 19:55:37 +0000
Message-ID: <472403.rc4393448769@nixpkgs.nixlore.dev>
In-Reply-To: <472403.rc4390904009@nixpkgs.nixlore.dev>
References: <472403@nixpkgs.nixlore.dev> <472403.rc4390904009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472403#discussion_r4393448769
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pam-insults/package.nix b/pkgs/by-name/pa/pam-insults/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "pam-insults";
> +  version = "0.2.2-unstable-2025-12-19";
> +
> +  src = fetchFromGitHub {
> +    owner = "cgoesche";
> +    repo = "0.2.2-pam-insults";

Oops, I'm not sure how this was building before with that...fixed now
