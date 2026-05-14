From: "nanoyaki" <nanoyaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpantom-lsp: init at 0.7.0
Date: Thu, 14 May 2026 17:09:43 +0000
Message-ID: <504192.rc3243014646@nixpkgs.nixlore.dev>
In-Reply-To: <504192.rc3240510555@nixpkgs.nixlore.dev>
References: <504192@nixpkgs.nixlore.dev> <504192.rc3240510555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504192#discussion_r3243014646
X-GitHub-Login: nanoyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phpantom-lsp/package.nix b/pkgs/by-name/ph/phpantom-lsp/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  cargoHash = "sha256-pXP4qItYgmUXVx9XwMdS6WLVc5lP7P4VX9+0TbhYrUc=";
> +
> +  checkFlags = [
> +    "--test"
> +    "completion_inheritance"
> +  ];
> +
> +  nativeBuildInputs = [ versionCheckHook ];

I think my brain stopped working there for a second 🗿. Working on it!
