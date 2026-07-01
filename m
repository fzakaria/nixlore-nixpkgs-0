From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] civicrm init at 6.15.3
Date: Wed, 01 Jul 2026 18:18:28 +0000
Message-ID: <537513.rc3508184482@nixpkgs.nixlore.dev>
In-Reply-To: <537513.patch.c6a64e8e4562@nixpkgs.nixlore.dev>
References: <537513@nixpkgs.nixlore.dev> <537513.patch.c6a64e8e4562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537513#discussion_r3508184482
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/civicrm/package.nix b/pkgs/by-name/ci/civicrm/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    homepage = "https://civicrm.org/";
> +    changelog = "https://download.civicrm.org/release/${finalAttrs.version}";
> +    description = "Standalone version of CiviCRM, a CRM software for non-profit organizations";
> +    license = lib.licenses.agpl3Plus;

also it's freely licensed, why not build from source?
