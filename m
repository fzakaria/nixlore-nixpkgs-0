From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ibind: init at 0.1.22
Date: Tue, 24 Mar 2026 20:47:41 +0000
Message-ID: <492576.rc2984177039@nixpkgs.nixlore.dev>
In-Reply-To: <492576.rc2928125197@nixpkgs.nixlore.dev>
References: <492576@nixpkgs.nixlore.dev> <492576.rc2928125197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492576#discussion_r2984177039
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ibind/default.nix b/pkgs/development/python-modules/ibind/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  setuptools,
> +
> +  pycryptodome,
> +  requests,
> +  urllib3,
> +  websocket-client,
> +
> +  pytestCheckHook,

Is there some standard for this? I don’t think I’ve ever seen anything like this in Nixpkgs?
