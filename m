From: "hakan-demirli" <hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hardware.displaylink: fix unknown driver assertion
Date: Wed, 25 Feb 2026 15:41:53 +0000
Message-ID: <491981.r3855102706@nixpkgs.nixlore.dev>
In-Reply-To: <491981@nixpkgs.nixlore.dev>
References: <491981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491981#pullrequestreview-3855102706
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This part works for me. Tested on an old Asus laptop.
```
      services.xserver.drivers = [
        {
          name = "displaylink";
          display = false;
        }
      ];
```

Though, I cant vouch for the new `ignore` parameter as I haven't tested it.

Reviewed-by: hakan-demirli <hakan-demirli@users.noreply.github.com>
