From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nvidia-container-toolkit:The CDI files automatically generated under WSL will mount the files in the wrong place.
Date: Fri, 16 Jan 2026 22:57:55 +0000
Message-ID: <473545.c3762152188@nixpkgs.nixlore.dev>
In-Reply-To: <473545@nixpkgs.nixlore.dev>
References: <473545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473545#issuecomment-3762152188
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@inschrift-spruch-raum You can check https://github.com/NixOS/nixpkgs/pull/480839

With https://github.com/NixOS/nixpkgs/pull/480839 now you can do:

```nix
nvidia-container-toolkit = {
  enable = true;
  disable-hooks = [];
};
```
