From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/kavita: improve secret/credential support
Date: Wed, 02 Sep 2026 00:50:05 +0000
Message-ID: <558959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558959
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Misterio77 : I noticed `nixos/kavita` module only allows users to hide/obfuscate the `TokenKey` from nix store. However, there are no options to hide/obfuscate other secrets. I am integrating Kavita with my OIDC provider and there is only option to specify it in plain text at this moment:

```
services.kavita.settings.OpenIdConnectSettings.Secret = "oidc_client_secret_in_plaintext";
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/558959
