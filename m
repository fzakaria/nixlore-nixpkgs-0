From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] alsa-tools: drop tools relying on gtk2; various: drop
Date: Thu, 29 Jan 2026 00:54:39 +0000
Message-ID: <467307.rc2739270640@nixpkgs.nixlore.dev>
In-Reply-To: <467307.patch.5c88b85fd443@nixpkgs.nixlore.dev>
References: <467307@nixpkgs.nixlore.dev> <467307.patch.5c88b85fd443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467307#discussion_r2739270640
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -498,6 +498,7 @@ mapAliases {
>    cotton = throw "'cotton' has been removed since it is vulnerable to CVE-2025-62518 and upstream is unmaintained"; # Added 2025-10-26
>    cpp-ipfs-api = throw "'cpp-ipfs-api' has been renamed to/replaced by 'cpp-ipfs-http-client'"; # Converted to throw 2025-10-27
>    cpr = warnAlias "'cpr' has been renamed to/replaced by 'libcpr'" libcpr; # Added 2025-11-17
> +  cqrlog = throw "'cqrlog' was removed due to lack of maintenance and relying on gtk2"; # Added 2025-12-02

There's a BSD port that uses Qt6: https://www.freshports.org/comms/cqrlog.
