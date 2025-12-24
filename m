From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frugal: drop
Date: Wed, 24 Dec 2025 13:38:12 +0000
Message-ID: <472786.rc2645711287@nixpkgs.nixlore.dev>
In-Reply-To: <472786.rc2645018155@nixpkgs.nixlore.dev>
References: <472786@nixpkgs.nixlore.dev> <472786.rc2645018155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472786#discussion_r2645711287
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -617,6 +614,7 @@ mapAliases {
>    freeimage = throw "freeimage was removed due to numerous vulnerabilities"; # Added 2025-10-23
>    freerdp3 = throw "'freerdp3' has been renamed to/replaced by 'freerdp'"; # Converted to throw 2025-10-27
>    freerdpUnstable = throw "'freerdpUnstable' has been renamed to/replaced by 'freerdp'"; # Converted to throw 2025-10-27
> +  frugal = throw "'frugal' was removed because upstream has been pulled"; # Added 2025-12-20

hmm I had thought these were separate projects

The workiva one seemed like an implementation + some extensions to the protocol + bindings (https://web.archive.org/web/20201215103139/https://github.com/Workiva/frugal), whereas the cloudwego one looked like only a serializer/deserializer specialized on golang. But I'm not really sure

I had also checked out cloudwego/frugal and couldn't find commonality between the top contributors on the wayback page for workiva/frugal and the top contributors to cloudwego/frugal
