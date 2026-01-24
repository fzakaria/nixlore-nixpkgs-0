From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacefm: drop
Date: Sat, 24 Jan 2026 00:47:13 +0000
Message-ID: <483227.rc2723307716@nixpkgs.nixlore.dev>
In-Reply-To: <483227.patch.2eee48a26512@nixpkgs.nixlore.dev>
References: <483227@nixpkgs.nixlore.dev> <483227.patch.2eee48a26512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483227#discussion_r2723307716
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1639,6 +1639,7 @@ mapAliases {
>    SP800-90B_EntropyAssessment = throw "'SP800-90B_EntropyAssessment' has been renamed to/replaced by 'sp800-90b-entropyassessment'"; # Converted to throw 2025-10-27
>    space-orbit = throw "'space-orbit' has been removed because it is unmaintained; Debian upstream stopped tracking it in 2011."; # Added 2025-06-08
>    SPAdes = throw "'SPAdes' has been renamed to/replaced by 'spades'"; # Converted to throw 2025-10-27
> +  spacefm = throw "spacefm was dropped since it was unmaintained."; # Added 2026-01-24

```suggestion
  spacefm = throw "spacefm was dropped since it was unmaintained upstream."; # Added 2026-01-24
```
