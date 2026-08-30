From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode: 1.133.0 -> 1.135.0
Date: Sun, 30 Aug 2026 19:35:10 +0000
Message-ID: <556867.rc3890330697@nixpkgs.nixlore.dev>
In-Reply-To: <556867.rc3888437328@nixpkgs.nixlore.dev>
References: <556867@nixpkgs.nixlore.dev> <556867.rc3888437328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556867#discussion_r3890330697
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

Not sure why it didn't work when you tried it, then. Since 1.135.0 is now out, I've just pushed that to your branch. Still building.
