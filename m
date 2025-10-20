From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] funkwhale: init dependencies
Date: Mon, 20 Oct 2025 22:31:27 +0000
Message-ID: <453976.rc2446275776@nixpkgs.nixlore.dev>
In-Reply-To: <453976.patch.e9d565b25c8f@nixpkgs.nixlore.dev>
References: <453976@nixpkgs.nixlore.dev> <453976.patch.e9d565b25c8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453976#discussion_r2446275776
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lb-matching-tools/default.nix b/pkgs/development/python-modules/lb-matching-tools/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  pythonImportsCheck = [ "lb_matching_tools" ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "ListenBrainz tools for matching metadata to and from MusicBrainz";
> +    homepage = "https://github.com/metabrainz/listenbrainz-matching-tools";
> +    changelog = "https://github.com/metabrainz/listenbrainz-matching-tools/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/metabrainz/listenbrainz-matching-tools/releases/tag/${src.tag}";
```
