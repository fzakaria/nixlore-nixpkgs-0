From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mopidy-listenbrainz: init 0.3.0
Date: Thu, 17 Jul 2025 05:04:32 +0000
Message-ID: <425939.rc2212265298@nixpkgs.nixlore.dev>
In-Reply-To: <425939.patch.bbb906562db3@nixpkgs.nixlore.dev>
References: <425939@nixpkgs.nixlore.dev> <425939.patch.bbb906562db3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425939#discussion_r2212265298
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mopidy/listenbrainz.nix b/pkgs/applications/audio/mopidy/listenbrainz.nix
> @@ -0,0 +1,39 @@
> [...]
> +  #pythonImportsCheck = [ "mopidy-listenbrainz" ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/suaviloquence/mopidy-listenbrainz";
> +    description = "Mopidy extension for recording played tracks and getting recommendations to Listenbrainz, a libre alternative to Last.fm";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ bohanubis ];
> +  };

```suggestion
  meta = {
    homepage = "https://github.com/suaviloquence/mopidy-listenbrainz";
    description = "Mopidy extension for recording played tracks and getting recommendations to Listenbrainz, a libre alternative to Last.fm";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ bohanubis ];
  };
```
