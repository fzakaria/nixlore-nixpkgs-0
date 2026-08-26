From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyopenjtalk-plus: init at 0.4.1.post9, enable japanese support on piper-tts
Date: Wed, 26 Aug 2026 00:31:16 +0000
Message-ID: <556403.rc3858680996@nixpkgs.nixlore.dev>
In-Reply-To: <556403.rc3854508610@nixpkgs.nixlore.dev>
References: <556403@nixpkgs.nixlore.dev> <556403.rc3854508610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556403#discussion_r3858680996
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyopenjtalk-plus/default.nix b/pkgs/development/python-modules/pyopenjtalk-plus/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +  pname = "pyopenjtalk-plus";
> +  version = "0.4.1.post9";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "tsukumijima";
> +    repo = "pyopenjtalk-plus";
> +    tag = "v0.4.1-post9";

Saw the LLM make the mistake, forgot to fix it. *sigh* Seems to be a common LLM mistake, too. Sorry and thanks.
