From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epifaster: init at 1.0
Date: Tue, 02 Jun 2026 23:44:47 +0000
Message-ID: <526465.rc3345096696@nixpkgs.nixlore.dev>
In-Reply-To: <526465.patch.779d7973306c@nixpkgs.nixlore.dev>
References: <526465@nixpkgs.nixlore.dev> <526465.patch.779d7973306c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526465#discussion_r3345096696
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epifaster/package.nix b/pkgs/by-name/ep/epifaster/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    hash = "sha256-klTqsW6pzrlxoRhh/4DoVtMYEOkt62Hu+o4SKobJAV4=";
> +  };
> +
> +  cargoHash = "sha256-LoSEGRgS/AuGk2KCEZKqDskPm083Jj59OtBShvBWxtQ=";
> +
> +  postPatch = ''
> +    substituteInPlace src/main.rs \
> +      --replace '".local/lib/epiclang/plugins"' '"${placeholder "out"}/lib/epiclang/plugins"'

- https://github.com/NixOS/nixpkgs/issues/356002
