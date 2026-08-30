From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode: 1.133.0 -> 1.135.0
Date: Sun, 30 Aug 2026 04:15:15 +0000
Message-ID: <556867.rc3888437328@nixpkgs.nixlore.dev>
In-Reply-To: <556867.patch.a6e0f597736e@nixpkgs.nixlore.dev>
References: <556867@nixpkgs.nixlore.dev> <556867.patch.a6e0f597736e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556867#discussion_r3888437328
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
> @@ -34,16 +34,16 @@ let
>  
>    hash =
>      {
> -      x86_64-linux = "sha256-K/GpDS8AivAJ6zxKe9CEm5JHoFiM05pASgseaRvmgWE=";
> +      x86_64-linux = "sha256-kzYXAHn1J/HKYtrTmUewINsGvT6Mrn4eYJe+pZTzdzM=";
>        aarch64-linux = "sha256-1u5D2VoiULvHrs1GdWJGXlCvzHXwvrQGltla0IyqfXo=";

This (and presumably `armv7l-linux`) needs to be updated too.
