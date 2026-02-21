From: "spreetin" <spreetin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsmb2: init at 6.2
Date: Sat, 21 Feb 2026 18:21:42 +0000
Message-ID: <492526.rc2836432413@nixpkgs.nixlore.dev>
In-Reply-To: <492526.rc2835566642@nixpkgs.nixlore.dev>
References: <492526@nixpkgs.nixlore.dev> <492526.rc2835566642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492526#discussion_r2836432413
X-GitHub-Login: spreetin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libsmb2/package.nix b/pkgs/by-name/li/libsmb2/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "sahlberg";
> +    repo = "libsmb2";
> +    tag = "${finalAttrs.pname}-${finalAttrs.version}";
> +    hash = "sha256-2leW52nOtRo+jYdU0LhM2Qt0teimJg3QXxXVEydtKtQ=";
> +  };
> +

I've not used that flag before, and am thus not sure how it would be beneficial here?
