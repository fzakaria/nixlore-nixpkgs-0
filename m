From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {crabfit-api,crabfit-frontend,nixos/crabfit}: drop
Date: Thu, 11 Dec 2025 22:42:08 +0000
Message-ID: <466336.rc2612301348@nixpkgs.nixlore.dev>
In-Reply-To: <466336.rc2611234901@nixpkgs.nixlore.dev>
References: <466336@nixpkgs.nixlore.dev> <466336.rc2611234901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466336#discussion_r2612301348
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -458,6 +458,8 @@ mapAliases {
>    cotton = throw "'cotton' has been removed since it is vulnerable to CVE-2025-62518 and upstream is unmaintained"; # Added 2025-10-26
>    cpp-ipfs-api = throw "'cpp-ipfs-api' has been renamed to/replaced by 'cpp-ipfs-http-client'"; # Converted to throw 2025-10-27
>    cpr = warnAlias "'cpr' has been renamed to/replaced by 'libcpr'" libcpr; # Added 2025-11-17
> +  crabfit-api = throw "'crabfit-api' has been removed because it is unmaintained upstream and insecure."; # Added 2025-11-29
> +  crabfit-frontend = throw "'crabfit-frontend' has been removed because it is unmaintained upstream and it is to be used with 'crabfit-api', which is insecure."; # Added 2025-11-29

I am not aware of one, but also did not look particularly hard. If anyone has a suggestion, they can let me know (before this is merged) or make a PR (after).
