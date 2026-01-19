From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: add ghidralib
Date: Mon, 19 Jan 2026 20:44:49 +0000
Message-ID: <481428.rc2706033675@nixpkgs.nixlore.dev>
In-Reply-To: <481428.rc2703025680@nixpkgs.nixlore.dev>
References: <481428@nixpkgs.nixlore.dev> <481428.rc2703025680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481428#discussion_r2706033675
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/extensions/ghidralib/default.nix b/pkgs/tools/security/ghidra/extensions/ghidralib/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  meta = {
> +    description = "A Pythonic Ghidra standard library";
> +    homepage = "https://github.com/msm-code/ghidralib";
> +    maintainers = with lib.maintainers; [
> +      BonusPlay
> +      msm
> +    ];

fixed
