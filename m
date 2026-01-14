From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-vscode.vscode-speech: init at 0.16.0
Date: Wed, 14 Jan 2026 21:22:25 +0000
Message-ID: <479991.rc2692092745@nixpkgs.nixlore.dev>
In-Reply-To: <479991.patch.ff1fd231481c@nixpkgs.nixlore.dev>
References: <479991@nixpkgs.nixlore.dev> <479991.patch.ff1fd231481c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479991#discussion_r2692092745
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/ms-vscode.vscode-speech/default.nix b/pkgs/applications/editors/vscode/extensions/ms-vscode.vscode-speech/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    license = lib.licenses.unfree;
> +    platforms = [
> +      "x86_64-linux"
> +      "x86_64-darwin"
> +      "aarch64-linux"
> +      "aarch64-darwin"
> +    ];
> +    maintainers = [ ];

Please add yourself in the maintainer list.
