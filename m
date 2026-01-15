From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cwe-client-cli: drop; maintainers: drop tbwanderer
Date: Thu, 15 Jan 2026 22:25:43 +0000
Message-ID: <478449.rc2696184103@nixpkgs.nixlore.dev>
In-Reply-To: <478449.patch.927905c60a55@nixpkgs.nixlore.dev>
References: <478449@nixpkgs.nixlore.dev> <478449.patch.927905c60a55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478449#discussion_r2696184103
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -519,6 +512,7 @@ mapAliases {
>    curl-impersonate-chrome = warnAlias "curl-impersonate-chrome has been renamed to curl-impersonate" curl-impersonate; # Added 2025-11-02
>    curl-impersonate-ff = throw "curl-impersonate-ff has been removed because it is unmaintained upstream and has vulnerable dependencies. Use curl-impersonate instead."; # Added 2025-11-02
>    curlHTTP3 = warnAlias "'curlHTTP3' has been removed, as 'curl' now has HTTP/3 support enabled by default" curl; # Added 2025-08-22
> +  cwe-client-cli = throw "cwe-client-cli has been removed due to unclear licensing"; # Added 2026-01-10

I guess you can add that it was archived too
