From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lucide: init at 0.541.0
Date: Mon, 25 Aug 2025 13:46:09 +0000
Message-ID: <436766.rc2298157260@nixpkgs.nixlore.dev>
In-Reply-To: <436766.r3151549711@nixpkgs.nixlore.dev>
References: <436766@nixpkgs.nixlore.dev> <436766.r3151549711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436766#discussion_r2298157260
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/lucide/default.nix b/pkgs/data/fonts/lucide/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +}:
> +stdenvNoCC.mkDerivation rec {
> +  pname = "lucide";
> +  version = "0.541.0";
> +
> +  src = fetchurl {
> +    url = "https://unpkg.com/lucide-static@${version}/font/Lucide.ttf";
> +    sha256 = "sha256-H8ACnTkbR4N3yYbWuteZoqfPlLu+OGm/NEfweBad8uM=";

```suggestion
    hash = "sha256-H8ACnTkbR4N3yYbWuteZoqfPlLu+OGm/NEfweBad8uM=";
```
SRI hashes use the `hash` attribute.
