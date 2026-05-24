From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: update on 2026-05-24
Date: Sun, 24 May 2026 19:01:46 +0000
Message-ID: <523651.rc3295156378@nixpkgs.nixlore.dev>
In-Reply-To: <523651.rc3294928758@nixpkgs.nixlore.dev>
References: <523651@nixpkgs.nixlore.dev> <523651.rc3294928758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523651#discussion_r3295156378
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1946,16 +1946,12 @@ assertNoAdditions {
> [...]
>      {
>        dependencies = [ kulala-http-grammar ];
> -      buildInputs = [ curl ];
> -
> -      postPatch = ''
> -        substituteInPlace lua/kulala/config/defaults.lua \
> -          --replace-fail 'curl_path = "curl"' 'curl_path = "${lib.getExe curl}"'
> -      '';

Yeah, I'm gonna pull that update out, for now. Will want to package `kulala-core` first and I think that will need its own PR and validation.
