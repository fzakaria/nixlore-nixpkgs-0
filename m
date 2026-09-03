From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/93] home-assistant: 2026.8.3 -> 2026.9.0
Date: Thu, 03 Sep 2026 00:41:05 +0000
Message-ID: <559280.rc3919987913@nixpkgs.nixlore.dev>
In-Reply-To: <559280.patch.722e2e01d2b1@nixpkgs.nixlore.dev>
References: <559280@nixpkgs.nixlore.dev> <559280.patch.722e2e01d2b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559280#discussion_r3919987913
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/python-modules/gazetteer-matcher/default.nix b/pkgs/servers/home-assistant/python-modules/gazetteer-matcher/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  pythonImportsCheck = [
> +    "gazetteer_matcher"
> +  ];
> +
> +  meta = {
> +    description = "Constraint-driven intent recognizer for Home Assistant voice commands";
> +    homepage = "https://github.com/OHF-Voice/gazetteer-matcher";
> +    changelog = "https://github.com/OHF-Voice/gazetteer-matcher/blob/${finalAttrs.src.rev}/CHANGELOG.md";

tag
