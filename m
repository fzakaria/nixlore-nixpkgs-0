From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octobot: init at 2.1.1
Date: Fri, 03 Apr 2026 08:53:15 +0000
Message-ID: <506114.rc3032058867@nixpkgs.nixlore.dev>
In-Reply-To: <506114.r4054884422@nixpkgs.nixlore.dev>
References: <506114@nixpkgs.nixlore.dev> <506114.r4054884422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506114#discussion_r3032058867
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/octobot/package.nix b/pkgs/by-name/oc/octobot/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  meta = {
> +    changelog = "https://github.com/Drakkar-Software/OctoBot/blob/v${finalAttrs.version}/CHANGELOG.md";
> +    description = "Octobot is a powerful open-source cryptocurrency trading robot.";
> +    homepage = "https://www.octobot.cloud";
> +    license = lib.licenses.gpl3Only;
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    maintainers = with lib.maintainers; [ grandjeanlab ];
> +    mainProgram = "OctoBot";

```suggestion
    mainProgram = "octobot";
```
