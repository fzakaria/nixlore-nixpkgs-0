From: "jeffutter" <jeffutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iwlwifi: firmware load issues; wifi interface not appearing in nmcli
Date: Mon, 10 Nov 2025 00:48:00 +0000
Message-ID: <454246.c3509039244@nixpkgs.nixlore.dev>
In-Reply-To: <454246@nixpkgs.nixlore.dev>
References: <454246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454246#issuecomment-3509039244
X-GitHub-Login: jeffutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, the following seems to have fixed it for me on `6.17`

```nix
boot.initrd.extraFirmwarePaths = [ "iwlwifi-ma-b0-gf-a0-89.ucode.zst" ];
```

Why is this needed now? No idea 😆
