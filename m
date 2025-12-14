From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sfizz-ui: new package, to reflect the upstream split of sfizz
Date: Sun, 14 Dec 2025 23:46:19 +0000
Message-ID: <457744.rc2617605062@nixpkgs.nixlore.dev>
In-Reply-To: <457744.patch.fb4873ffb8db@nixpkgs.nixlore.dev>
References: <457744@nixpkgs.nixlore.dev> <457744.patch.fb4873ffb8db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457744#discussion_r2617605062
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sf/sfizz-ui/package.nix b/pkgs/by-name/sf/sfizz-ui/package.nix

```suggestion
    description = "SFZ based sampler, providing AU / LV2 / PD / VST3 plugins using the sfizz library";
    homepage = "https://github.com/sfztools/sfizz-ui";
    changelog = "https://github.com/sfztools/sfizz-ui/releases/tag/${finalAttrs.version}";
```
