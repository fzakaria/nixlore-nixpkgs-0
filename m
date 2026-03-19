From: "kurogeek" <kurogeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ppf-datamatrix: init at 0.2
Date: Thu, 19 Mar 2026 05:09:38 +0000
Message-ID: <500933.rc2957889658@nixpkgs.nixlore.dev>
In-Reply-To: <500933.rc2954476428@nixpkgs.nixlore.dev>
References: <500933@nixpkgs.nixlore.dev> <500933.rc2954476428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500933#discussion_r2957889658
X-GitHub-Login: kurogeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ppf-datamatrix/default.nix b/pkgs/development/python-modules/ppf-datamatrix/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  meta = {
> +    description = "Pure-python package to generate data matrix codes";
> +    homepage = "https://github.com/adrianschlatter/ppf.datamatrix";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ kurogeek ];
> +    changelog = "https://github.com/adrianschlatter/ppf.datamatrix/blob/v${finalAttrs.version}/CHANGELOG.md";

I will change it to `https://github.com/adrianschlatter/ppf.datamatrix/releases/tag/v${finalAttrs.src.tag}`
