From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ngrok:_Update_download_refs_for_ngrok,_no_longe?= =?utf-8?q?r_use_equinox.io_and_i=E2=80=A6?=
Date: Mon, 09 Mar 2026 19:20:34 +0000
Message-ID: <486782.rc2907454029@nixpkgs.nixlore.dev>
In-Reply-To: <486782.patch.1ad9905a9d1c@nixpkgs.nixlore.dev>
References: <486782@nixpkgs.nixlore.dev> <486782.patch.1ad9905a9d1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486782#discussion_r2907454029
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ng/ngrok/versions.json b/pkgs/by-name/ng/ngrok/versions.json
> @@ -1,37 +1,37 @@
>  {
>    "linux-386": {
>      "sys": "linux-386",
> -    "url": "https://bin.equinox.io/a/nNTqdX4Ydi/ngrok-v3-3.31.0-linux-386",
> +    "url": "https://bin.ngrok.com/a/nNTqdX4Ydi/ngrok-v3-3.31.0-linux-386",

This doesn't match the urls that `https://update.ngrok-agent.com/check` supplies (still equinox).

When I run `nix-shell maintainers/scripts/update.nix --argstr package ngrok` the versions get updated, but the equinox URLs are used.

Could you run the update-script to update the urls (and version)? and/or update the response of `https://update.ngrok-agent.com/check` to use the new urls?
