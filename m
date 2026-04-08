From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octobot-bin: init at 2.1.1
Date: Wed, 08 Apr 2026 07:20:25 +0000
Message-ID: <507545.rc3049759090@nixpkgs.nixlore.dev>
In-Reply-To: <507545.patch.6388dcb459ba@nixpkgs.nixlore.dev>
References: <507545@nixpkgs.nixlore.dev> <507545.patch.6388dcb459ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507545#discussion_r3049759090
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/octobot-bin/package.nix b/pkgs/by-name/oc/octobot-bin/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    changelog = "https://github.com/Drakkar-Software/OctoBot/blob/v${finalAttrs.version}/CHANGELOG.md";
> +    description = "Octobot is a powerful open-source cryptocurrency trading robot.";
> +    homepage = "https://www.octobot.cloud";
> +    license = lib.licenses.gpl3Only;

```suggestion
    license = lib.licenses.gpl3Plus;
```
