From: "pjrm" <pjrm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sure: init at 0.7.1
Date: Sun, 07 Jun 2026 20:19:55 +0000
Message-ID: <506299.rc3370022322@nixpkgs.nixlore.dev>
In-Reply-To: <506299.rc3328369159@nixpkgs.nixlore.dev>
References: <506299@nixpkgs.nixlore.dev> <506299.rc3328369159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506299#discussion_r3370022322
X-GitHub-Login: pjrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sure/package.nix b/pkgs/by-name/su/sure/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +  meta = {
> +    changelog = "https://github.com/we-promise/sure/releases/tag/v${version}";
> +    description = "Personal finance app for everyone";
> +    homepage = "https://sure.am/";
> +    license = lib.licenses.agpl3Only;
> +    maintainers = with lib.maintainers; [
> +      pjrm
> +    ];

Since you're not listed in maintainer-list.nix yet, I'd prefer to add you as a maintainer once this PR has been merged.
