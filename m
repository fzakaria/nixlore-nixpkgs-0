From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] octobot v2.1.1
Date: Thu, 02 Apr 2026 11:10:43 +0000
Message-ID: <505971.rc3027409605@nixpkgs.nixlore.dev>
In-Reply-To: <505971.patch.2e15b156b1f4@nixpkgs.nixlore.dev>
References: <505971@nixpkgs.nixlore.dev> <505971.patch.2e15b156b1f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505971#discussion_r3027409605
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/octobot/package.nix b/pkgs/by-name/oc/octobot/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    chmod +x $out/bin/${finalAttrs.pname}
> +  '';
> +
> +  meta = {
> +    changelog = "https://github.com/Drakkar-Software/OctoBot/blob/v${finalAttrs.version}/CHANGELOG.md";
> +    description = "Octobot is a powerful open-source cryptocurrency trading robot.";
> +    homepage = "https://www.octobot.cloud";
> +    license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Only;
```
