From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tonearm: init at 1.1.0
Date: Fri, 30 Jan 2026 15:48:47 +0000
Message-ID: <482825.rc2746885106@nixpkgs.nixlore.dev>
In-Reply-To: <482825.patch.f7d667dde28a@nixpkgs.nixlore.dev>
References: <482825@nixpkgs.nixlore.dev> <482825.patch.f7d667dde28a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482825#discussion_r2746885106
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tonearm/package.nix b/pkgs/by-name/to/tonearm/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +    gst_all_1.gst-plugins-good
> +    gst_all_1.gst-plugins-bad
> +    libsecret
> +  ];
> +  doCheck = false;
> +  nativeBuildInputs = [
> +    pkg-config
> +    gtk4

Which binary do we need from gtk4? Otherwise it goes to buildInputs
