From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.gpy: remove at 1.13.2
Date: Fri, 14 Nov 2025 09:21:59 +0000
Message-ID: <457904.rc2526654856@nixpkgs.nixlore.dev>
In-Reply-To: <457904.patch.7338e96ef0c5@nixpkgs.nixlore.dev>
References: <457904@nixpkgs.nixlore.dev> <457904.patch.7338e96ef0c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457904#discussion_r2526654856
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -185,6 +185,7 @@ mapAliases {
>    googleapis_common_protos = throw "'googleapis_common_protos' has been renamed to/replaced by 'googleapis-common-protos'"; # Converted to throw 2025-10-29
>    gpapi = throw "'gpapi' has been superseded by google-api-python-client"; # Added 2025-11-09
>    gplaycli = throw "'gplaycli' has been removed as it was broken and lacked maintenance"; # Added 2025-11-09
> +  gpy = throw "'gpy' has been renamed as it is based on 'paramz', which was removed"; # added 2025-11-10

```suggestion
  gpy = throw "'gpy' has been removed as it is based on 'paramz', which was removed"; # added 2025-11-10
```
