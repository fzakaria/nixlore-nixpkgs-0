From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aseprite: add darwin support
Date: Fri, 23 Jan 2026 02:27:25 +0000
Message-ID: <477632.rc2719348135@nixpkgs.nixlore.dev>
In-Reply-To: <477632.rc2719123114@nixpkgs.nixlore.dev>
References: <477632@nixpkgs.nixlore.dev> <477632.rc2719123114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477632#discussion_r2719348135
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/aseprite/package.nix b/pkgs/by-name/as/aseprite/package.nix
> @@ -149,6 +157,34 @@ clangStdenv.mkDerivation (finalAttrs: {
> [...]
> +            "$icons/''${prefix}256.png"
> +        done
> +      fi
> +
> +      # Keep $out/bin clean on Darwin; the bundle lives under $out/Applications.
> +      rmdir "$out/bin" 2>/dev/null || true
> +    ''}
>    '';

done
