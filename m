From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pipewire: 1.4.10 -> 1.6.0, pipewire and wireplumber: move to by-name, modernize
Date: Mon, 23 Mar 2026 13:31:11 +0000
Message-ID: <492490.c4110624167@nixpkgs.nixlore.dev>
In-Reply-To: <492490@nixpkgs.nixlore.dev>
References: <492490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492490#issuecomment-4110624167
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested my LDAC headphones and they work fine, here is my config:
```nix
{
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
    settings = {
      General = {
        FastConnectable = true;
        Experimental = true;
      };
      Policy = {
        AutoEnable = false;
      };
    };
  };
}
```
