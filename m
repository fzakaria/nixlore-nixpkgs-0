From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mopidy-listenbrainz: init 0.3.0
Date: Thu, 17 Jul 2025 05:03:42 +0000
Message-ID: <425939.rc2212264438@nixpkgs.nixlore.dev>
In-Reply-To: <425939.patch.bbb906562db3@nixpkgs.nixlore.dev>
References: <425939@nixpkgs.nixlore.dev> <425939.patch.bbb906562db3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425939#discussion_r2212264438
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mopidy/listenbrainz.nix b/pkgs/applications/audio/mopidy/listenbrainz.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pname = "mopidy-listenbrainz";
> +  version = "0.3.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner= "suaviloquence";
> +    repo = "mopidy-listenbrainz";
> +    rev = "v0.3.0";

```suggestion
    tag = "v${version}";
```
That's mostly what rec is used for
