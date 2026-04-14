From: "Fanevark" <Fanevark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citrix_workspace: 25.08.111 -> 26.01.0.150
Date: Tue, 14 Apr 2026 19:30:26 +0000
Message-ID: <509451.rc3081903572@nixpkgs.nixlore.dev>
In-Reply-To: <509451.rc3081884162@nixpkgs.nixlore.dev>
References: <509451@nixpkgs.nixlore.dev> <509451.rc3081884162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509451#discussion_r3081903572
X-GitHub-Login: Fanevark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/citrix-workspace/sources.nix b/pkgs/applications/networking/remote/citrix-workspace/sources.nix
> @@ -21,6 +21,14 @@ let
>    #
>    # The latest versions can be found at https://www.citrix.com/downloads/workspace-app/linux/
>    supportedVersions = lib.mapAttrs mkVersionInfo {
> +    "26.01.0" = {
> +      major = "26";
> +      minor = "01";
> +      patch = "0";
> +      hash = lib.fakeSha256;

Oups it indeed is, forgot to push the amended commit with the correct hash...
