From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flutter324: drop
Date: Wed, 29 Oct 2025 21:55:36 +0000
Message-ID: <456062.rc2475667249@nixpkgs.nixlore.dev>
In-Reply-To: <456062.patch.149d268fc409@nixpkgs.nixlore.dev>
References: <456062@nixpkgs.nixlore.dev> <456062.patch.149d268fc409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456062#discussion_r2475667249
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-auth/package.nix b/pkgs/by-name/en/ente-auth/package.nix
> @@ -1,31 +1,31 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "ente-io";
>      repo = "ente";
> -    sparseCheckout = [ "mobile/apps/auth" ];
> +    sparseCheckout = [ "mobile" ];
>      tag = "auth-v${version}";
> -    hash = "sha256-VpxF6BMofCgMWcxsscbYC3uYse0QZyTBf84zN03leC4=";
> +    hash = "sha256-M0HLRRwrygClfA+5xguqzOzktdR9I5Zu2Ne2hfXkG88=";

This time I properly tested it, and I confirm it fixes the blocking issue, updating from 4.4.4 to 4.4.8-beta is seamless, I'm kept logged in.
```suggestion
  version = "4.4.8-beta";

  src = fetchFromGitHub {
    owner = "ente-io";
    repo = "ente";
    sparseCheckout = [ "mobile" ];
    tag = "auth-v${version}";
    hash = "sha256-3it1tf/Gj8RBF+Htei4LHrXTJACHR4O2kmPPg3SqNfo=";
```
