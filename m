From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/93] home-assistant: 2026.8.3 -> 2026.9.0
Date: Thu, 03 Sep 2026 16:30:57 +0000
Message-ID: <559280.rc3926553274@nixpkgs.nixlore.dev>
In-Reply-To: <559280.patch.722e2e01d2b1@nixpkgs.nixlore.dev>
References: <559280@nixpkgs.nixlore.dev> <559280.patch.722e2e01d2b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559280#discussion_r3926553274
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/python-modules/gazetteer-matcher/default.nix b/pkgs/servers/home-assistant/python-modules/gazetteer-matcher/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  ];
> +
> +  meta = {
> +    changelog = "https://github.com/OHF-Voice/gazetteer-matcher/blob/${finalAttrs.src.tag}/CHANGELOG.md";
> +    description = "Constraint-driven intent recognizer for Home Assistant voice commands";
> +    homepage = "https://github.com/OHF-Voice/gazetteer-matcher";
> +    license = lib.licenses.asl20;
> +    mainProgram = "gazetteer-matcher";

```suggestion
    mainProgram = "gazetteer-match";
```
