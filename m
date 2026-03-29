From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flow5: init at 7.55
Date: Sun, 29 Mar 2026 20:24:42 +0000
Message-ID: <504152.rc3006726437@nixpkgs.nixlore.dev>
In-Reply-To: <504152.patch.3b929e2577c7@nixpkgs.nixlore.dev>
References: <504152@nixpkgs.nixlore.dev> <504152.patch.3b929e2577c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504152#discussion_r3006726437
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flow5/package.nix b/pkgs/by-name/fl/flow5/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    done
> +
> +    substituteInPlace fl5-app/fl5-app.pro \
> +      --replace-fail 'desktop.path = $$(HOME)/.local/share/applications' "desktop.path = $out/share/applications"
> +  '';
> +
> +  meta = {
> +    description = "flow5 is a potential flow solver with built-in pre- and post-processing functionalities.";

```suggestion
    description = "Potential flow solver with built-in pre- and post-processing functionalities.";
```
