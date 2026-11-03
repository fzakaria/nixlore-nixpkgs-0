From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octl: init at 0.0.31
Date: Tue, 03 Nov 2026 10:52:44 +0000
Message-ID: <560795.rc4453703047@nixpkgs.nixlore.dev>
In-Reply-To: <560795.rc4410432759@nixpkgs.nixlore.dev>
References: <560795@nixpkgs.nixlore.dev> <560795.rc4410432759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560795#discussion_r4453703047
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/octl/package.nix b/pkgs/by-name/oc/octl/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    installShellFiles
> +    makeWrapper
> +  ];
> +
> +  # Tests requires either network connection, OUTSCALE credentials, or writable home directory.
> +  doCheck = false;

Even if the list is long, we're generally better off using a disable list as we will benefit from working tests on future update without having to add them manually :thinking:
