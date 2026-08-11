From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] romm: init at 5.1.0; nixos/romm: init
Date: Tue, 11 Aug 2026 10:42:56 +0000
Message-ID: <547607.rc3757228813@nixpkgs.nixlore.dev>
In-Reply-To: <547607.patch.254d9718be36@nixpkgs.nixlore.dev>
References: <547607@nixpkgs.nixlore.dev> <547607.patch.254d9718be36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547607#discussion_r3757228813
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

> If the Library as you received it specifies that a proxy can decide
whether future versions of the GNU Lesser General Public License shall
apply, that proxy's public statement of acceptance of any version is
permanent authorization for you to choose that version for the
Library.

The only sign I see for this being lgpl3**Only** rather than Plus is maybe this "Released under the LGPL license version 2.1 and version 3 (you can choose
which you'd like to be bound under)."
