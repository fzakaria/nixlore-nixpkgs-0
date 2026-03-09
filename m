From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ibind: init at 0.1.22
Date: Mon, 09 Mar 2026 20:07:37 +0000
Message-ID: <492576.rc2907673213@nixpkgs.nixlore.dev>
In-Reply-To: <492576.rc2899595939@nixpkgs.nixlore.dev>
References: <492576@nixpkgs.nixlore.dev> <492576.rc2899595939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492576#discussion_r2907673213
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ibind/default.nix b/pkgs/development/python-modules/ibind/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  doCheck = true;
> +  preCheck = ''
> +    # The file format is just wrong(?)
> +    # NOTE: already fixed upstream, remove when not needed anymore
> +    substituteInPlace "pytest.ini" \
> +      --replace-fail '[tool:pytest]' '[pytest]'
> +  '';
> +  nativeCheckInputs = [ pytestCheckHook ];

Done.
