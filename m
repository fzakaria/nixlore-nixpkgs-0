From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] romm: init at 5.1.0; nixos/romm: init
Date: Tue, 11 Aug 2026 10:49:58 +0000
Message-ID: <547607.rc3757273784@nixpkgs.nixlore.dev>
In-Reply-To: <547607.rc3757228813@nixpkgs.nixlore.dev>
References: <547607@nixpkgs.nixlore.dev> <547607.rc3757228813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547607#discussion_r3757273784
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/parse-crontab/default.nix b/pkgs/development/python-modules/parse-crontab/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Parse crontab schedules and compute execution times";
> +    homepage = "https://github.com/josiahcarlson/parse-crontab";
> +    license = with lib.licenses; [
> +      lgpl21Only
> +      lgpl3Only

I think it's fine to leave it until they update from the old pypi license identifiers to new ones then we'll know for sure
