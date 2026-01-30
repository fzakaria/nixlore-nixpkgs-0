From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: improve networking.wireless chapter
Date: Fri, 30 Jan 2026 12:58:38 +0000
Message-ID: <483534.rc2746152639@nixpkgs.nixlore.dev>
In-Reply-To: <483534.patch.ef6297778686@nixpkgs.nixlore.dev>
References: <483534@nixpkgs.nixlore.dev> <483534.patch.ef6297778686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483534#discussion_r2746152639
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/wireless.section.md b/nixos/doc/manual/configuration/wireless.section.md
> @@ -52,23 +74,140 @@ network={
> [...]
> +::: {.note}
> +Remember that after manually editing `imperative.conf` the wpa_supplicant daemon
> +needs to be restarted:
>  ```ShellSession
>  # systemctl restart wpa_supplicant.service
>  ```
> +or
> +```ShellSession

Is it not console for highlighting?
