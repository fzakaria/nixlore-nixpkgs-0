From: "wolflu05" <wolflu05@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plymouth: spinner theme not showing on boot
Date: Mon, 28 Sep 2026 19:06:11 +0000
Message-ID: <526076.c5876631897@nixpkgs.nixlore.dev>
In-Reply-To: <526076@nixpkgs.nixlore.dev>
References: <526076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526076#issuecomment-5876631897
X-GitHub-Login: wolflu05
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue with the spinner theme, and my custom theme with a progress bar, it only shows my progress bar with 100% on boot, but only when I add
```nix
boot.initrd.kernelModules = [ "i915" ];
```

How do I get the old behaviour back where the progress bar actually showed something useful? Is there anything I can do or a workaround I can try?
