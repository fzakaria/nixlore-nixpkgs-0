From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lycheeslicer: register lycheeslicer URI scheme
Date: Sun, 02 Aug 2026 07:48:31 +0000
Message-ID: <548348.rc3698299257@nixpkgs.nixlore.dev>
In-Reply-To: <548348.patch.a608b40d7032@nixpkgs.nixlore.dev>
References: <548348@nixpkgs.nixlore.dev> <548348.patch.a608b40d7032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548348#discussion_r3698299257
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ly/lycheeslicer/package.nix b/pkgs/by-name/ly/lycheeslicer/package.nix
> @@ -24,7 +24,10 @@ let
>      noDisplay = false;
>      exec = "lycheeslicer";
>      terminal = false;
> -    mimeTypes = [ "model/stl" ];
> +    mimeTypes = [
> +  "model/stl"
> +  "x-scheme-handler/lycheeslicer"
> +];

The new multi-line `mimeTypes` list is mis-indented compared to the rest of this `makeDesktopItem` block (e.g., the `keywords` list below). This will be reformatted by nixpkgs-fmt/nixfmt and may fail formatting checks; please align list items two spaces deeper than the attribute and align the closing `];` with the attribute indentation.
