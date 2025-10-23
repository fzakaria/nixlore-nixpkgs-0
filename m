From: "Kruziikrel13" <Kruziikrel13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] keychron-udev-rules: init at 23-10-2025
Date: Thu, 23 Oct 2025 04:39:53 +0000
Message-ID: <454769.c3435044602@nixpkgs.nixlore.dev>
In-Reply-To: <454769@nixpkgs.nixlore.dev>
References: <454769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454769#issuecomment-3435044602
X-GitHub-Login: Kruziikrel13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could be worth wrapping this in a NixOS module?

```nix
hardware.keychron = {
 enable = true;
 productId = 1313;
};
```

Could also be added to qmk firmware module.
