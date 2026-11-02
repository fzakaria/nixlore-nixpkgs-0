From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.uix: init
Date: Mon, 02 Nov 2026 13:36:26 +0000
Message-ID: <577766.rc4443019496@nixpkgs.nixlore.dev>
In-Reply-To: <577766.patch.7021d3713fb1@nixpkgs.nixlore.dev>
References: <577766@nixpkgs.nixlore.dev> <577766.patch.7021d3713fb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577766#discussion_r4443019496
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

```suggestion
        aliases = import ../servers/home-assistant/custom-lovelace-modules/aliases.nix self;
```

I think we can drop it in there. It shouldn't get auto-called.
