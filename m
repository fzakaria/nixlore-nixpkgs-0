From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add Plex kodi addon
Date: Sun, 24 Aug 2025 22:16:22 +0000
Message-ID: <435793.rc2296830763@nixpkgs.nixlore.dev>
In-Reply-To: <435793.rc2296819680@nixpkgs.nixlore.dev>
References: <435793@nixpkgs.nixlore.dev> <435793.rc2296819680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435793#discussion_r2296830763
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/addons/plex-for-kodi/default.nix b/pkgs/applications/video/kodi/addons/plex-for-kodi/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    six
> +    requests
> +    kodi-six
> +  ];
> +
> +  passthru = {

sorry, i confused myself... i hadn't looked at the code in sometime so my comment is wrong

`pythonPath` is for when `kodi` addons *export* python libraries that need to be added to `PYTHONPATH` - internal `python` libraries should be fine

for reference [this](https://github.com/NixOS/nixpkgs/blob/585cad673c3282ade77606b7897e216452e06c2b/pkgs/applications/video/kodi/wrapper.nix#L21-L30) is the relevant code

again... pardon my completely irrelevant comment :sweat_smile:
