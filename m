From: "lunagl" <lunagl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart: 0.15.5 -> 0.16.10
Date: Mon, 15 Jun 2026 10:35:01 +0000
Message-ID: <531887.rc3412789957@nixpkgs.nixlore.dev>
In-Reply-To: <531887.r4496302154@nixpkgs.nixlore.dev>
References: <531887@nixpkgs.nixlore.dev> <531887.r4496302154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531887#discussion_r3412789957
X-GitHub-Login: lunagl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart/webui.nix b/pkgs/by-name/st/stalwart/webui.nix
> @@ -0,0 +1,81 @@
> [...]
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "Stalwart WebUI";
> +    longDescription = ''
> +      Stalwart WebUI is schema-driven single-page application for administering Stalwart. After authentication the panel fetches a JSON schema from the server and dynamically generates all forms, lists, navigation, and layouts from that schema. Nothing is hardcoded.

Please add linebreaks. This is markdown so it doesn't matter for the end result but improves readability here.
