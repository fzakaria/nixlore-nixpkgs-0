From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ndjbdns: drop
Date: Fri, 02 Jan 2026 07:31:52 +0000
Message-ID: <472215.rc2656997961@nixpkgs.nixlore.dev>
In-Reply-To: <472215.patch.2163d28d341b@nixpkgs.nixlore.dev>
References: <472215@nixpkgs.nixlore.dev> <472215.patch.2163d28d341b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472215#discussion_r2656997961
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1116,6 +1116,7 @@ mapAliases {
>    nasc = throw "'nasc' has been removed as it was unmaintained and depends on deprecated webkitgtk_4_0"; # Added 2025-10-09
>    nats-streaming-server = throw "'nats-streaming-server' has been removed as critical bug fixes and security fixes will no longer be performed as of June of 2023"; # Added 2025-10-13
>    ncdu_2 = throw "'ncdu_2' has been renamed to/replaced by 'ncdu'"; # Converted to throw 2025-10-27
> +  ndjbdns = throw "'ndjbdns' has been removed as it has been pulled upstream"; # Converted to throw 2025-12-18

```suggestion
  ndjbdns = throw "'ndjbdns' has been removed as it has been pulled upstream"; # Added 2025-12-18
```
