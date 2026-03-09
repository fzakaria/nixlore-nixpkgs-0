From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kaldi-native-fbank: init at 1.22.3
Date: Mon, 09 Mar 2026 00:41:50 +0000
Message-ID: <498056.rc2902694838@nixpkgs.nixlore.dev>
In-Reply-To: <498056.patch.ee979d9ced99@nixpkgs.nixlore.dev>
References: <498056@nixpkgs.nixlore.dev> <498056.patch.ee979d9ced99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498056#discussion_r2902694838
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kaldi-native-fbank/default.nix b/pkgs/development/python-modules/kaldi-native-fbank/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  pybind11,
> +  kissfft,
> +}:
> +let
> +  pname = "kaldi-native-fbank";
> +  version = "1.22.3";
> +in
> +buildPythonPackage {

TODO: finalAttrs
