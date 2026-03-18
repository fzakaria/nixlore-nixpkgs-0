From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stoolap: init at 0.3.7
Date: Wed, 18 Mar 2026 09:59:15 +0000
Message-ID: <500725.rc2952236102@nixpkgs.nixlore.dev>
In-Reply-To: <500725.rc2952181685@nixpkgs.nixlore.dev>
References: <500725@nixpkgs.nixlore.dev> <500725.rc2952181685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500725#discussion_r2952236102
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stoolap/package.nix b/pkgs/by-name/st/stoolap/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    repo = "stoolap";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-NfGs9TDyX+8hC2bCGJL0AWFd3C1joowT061vea5hxx0=";
> +  };
> +
> +  cargoHash = "sha256-tzgxffwXd331Sz1xftXNBowqud29pKvbw+Epv01xOiQ=";
> +
> +  env = {

Nope, scrap that, Rust didn't like it: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/23238729192/job/67549339858#step:6:1610
