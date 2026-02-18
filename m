From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: mark package as insecure
Date: Wed, 18 Feb 2026 18:07:07 +0000
Message-ID: <491337.rc2823734420@nixpkgs.nixlore.dev>
In-Reply-To: <491337@nixpkgs.nixlore.dev>
References: <491337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491337#discussion_r2823734420
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/minio/default.nix b/pkgs/servers/minio/default.nix
> @@ -75,7 +75,7 @@ buildGoModule rec {
>      license = lib.licenses.agpl3Plus;
>      mainProgram = "minio";
>      knownVulnerabilities = [
> -      "minio has been abandoned by upstream, to be removed for 26.05"
> +      "minio has been abandoned by upstream and will be removed for 26.05. Users should migrate to alternatives such as garagefs, seaweedfs, or ceph. Tools like rclone can be used to move data."

> Garage, SeaweedFS or Ceph. Tools like Rclone

also not sure about the plural if we can't even mention a second one.
