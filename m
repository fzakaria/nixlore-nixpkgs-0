From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jack-client: init at 0.5.5
Date: Sun, 21 Jun 2026 04:13:38 +0000
Message-ID: <533115.rc3447894435@nixpkgs.nixlore.dev>
In-Reply-To: <533115.rc3445714600@nixpkgs.nixlore.dev>
References: <533115@nixpkgs.nixlore.dev> <533115.rc3445714600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533115#discussion_r3447894435
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jack-client/default.nix b/pkgs/development/python-modules/jack-client/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  pname = "jack-client";
> +  version = "0.5.5";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.7";
> +
> +  # Sources are also available here:
> +  # https://github.com/spatialaudio/jackclient-python/

Now changed:
``` nix
  src = fetchFromGitHub {
    owner = "spatialaudio";
    repo = "jackclient-python";
    tag = finalAttrs.version;
    hash = "sha256-SqDHFUlAtGbT/UJALykPvdP7+5KUlZkMpwYDjq+rU98=";
  };
  ```
