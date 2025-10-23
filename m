From: "Kruziikrel13" <Kruziikrel13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] keychron-udev-rules: init at 23-10-2025
Date: Thu, 23 Oct 2025 05:55:47 +0000
Message-ID: <454769.c3435276625@nixpkgs.nixlore.dev>
In-Reply-To: <454769@nixpkgs.nixlore.dev>
References: <454769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454769#issuecomment-3435276625
X-GitHub-Login: Kruziikrel13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol Given Keychron keyboards are QMK keyboards and make use of the qmk firmware. Would it be best to add them to the qmk nixos module? Or even as a sub option?

```nix
hardware.keyboard.qmk = {
 enable = true;
 keychron = {
  enable = true;
  idProduct = "0131";
 };
};
```
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/hardware/keyboard/qmk.nix
