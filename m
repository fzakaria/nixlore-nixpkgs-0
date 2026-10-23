From: "Holiu618" <Holiu618@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sangfor-scp: init at 0.4.5
Date: Fri, 23 Oct 2026 15:11:55 +0000
Message-ID: <577475.rc4361063269@nixpkgs.nixlore.dev>
In-Reply-To: <577475.patch.f2dedb485743@nixpkgs.nixlore.dev>
References: <577475@nixpkgs.nixlore.dev> <577475.patch.f2dedb485743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577475#discussion_r4361063269
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sangfor-scp/default.nix b/pkgs/development/python-modules/sangfor-scp/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  enabledTestPaths = [ "tests" ];
> +
> +  pythonImportsCheck = [ "sangfor_scp" ];
> +
> +  meta = {
> +    description = "Python client for the Sangfor Cloud Platform (SCP) Open-API";
> +    homepage = "https://github.com/erelbi/sangfor-scp";
> +    changelog = "https://github.com/erelbi/sangfor-scp/releases/tag/${src.tag}";

```suggestion
    changelog = "https://github.com/erelbi/sangfor-scp/releases/tag/${finalAttrs.src.tag}";
```
