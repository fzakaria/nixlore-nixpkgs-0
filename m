From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cisco-packet-tracer_{8,9}: rename from ciscoPacketTracer{8,9}
Date: Sun, 08 Feb 2026 12:48:33 +0000
Message-ID: <488313.rc2779230886@nixpkgs.nixlore.dev>
In-Reply-To: <488313.patch.8323e361a1f3@nixpkgs.nixlore.dev>
References: <488313@nixpkgs.nixlore.dev> <488313.patch.8323e361a1f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488313#discussion_r2779230886
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/cisco-packet-tracer_8/package.nix b/pkgs/by-name/ci/cisco-packet-tracer_8/package.nix
> @@ -135,14 +135,14 @@ let
>    };
>  
>    fhs-env = buildFHSEnv {
> -    name = "ciscoPacketTracer8-fhs-env";
> +    name = "cisco-packet-tracer-fhs-env";

```suggestion
    pname = "cisco-packet-tracer-fhs-env";
    inherit version;

```
