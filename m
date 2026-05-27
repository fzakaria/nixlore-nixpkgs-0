From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openvino-genai: init at 2026.2.0.0
Date: Wed, 27 May 2026 17:03:33 +0000
Message-ID: <524922.rc3312477442@nixpkgs.nixlore.dev>
In-Reply-To: <524922.patch.6924c43ffc27@nixpkgs.nixlore.dev>
References: <524922@nixpkgs.nixlore.dev> <524922.patch.6924c43ffc27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524922#discussion_r3312477442
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openvino-tokenizers/default.nix b/pkgs/development/python-modules/openvino-tokenizers/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  pythonImportsCheck = [ "openvino_tokenizers" ];
> +
> +  meta = {
> +    description = "OpenVINO Tokenizers Python API";
> +    homepage = "https://github.com/openvinotoolkit/openvino_tokenizers";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ ];

Same.
