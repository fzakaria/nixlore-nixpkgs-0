From: "oenu" <oenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.116 -> 1.118.1
Date: Tue, 05 May 2026 13:56:46 +0000
Message-ID: <516615.rc3188989643@nixpkgs.nixlore.dev>
In-Reply-To: <516615.patch.c3a457ec511c@nixpkgs.nixlore.dev>
References: <516615@nixpkgs.nixlore.dev> <516615.patch.c3a457ec511c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516615#discussion_r3188989643
X-GitHub-Login: oenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
> @@ -86,7 +86,7 @@ buildVscode {
>      src = fetchurl {
>        name = "vscode-server-${rev}.tar.gz";
>        url = "https://update.code.visualstudio.com/commit:${rev}/server-linux-x64/stable";
> -      hash = "sha256-HqcaLktkhw3BoEgyFwnMmP7/vuSl1OXZygrQreKeHnM=";
> +      hash = "sha256-DlRK0UfFjZ9mL9Xxafda+JimgHWbyiyUnK3lK0a/sOo='";

I believe that you might have an extra `'` in your sha
