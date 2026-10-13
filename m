From: "amz-x" <amz-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pantheon: desktop session crash when screen is turned off
Date: Tue, 13 Oct 2026 04:00:57 +0000
Message-ID: <573274.c6137937493@nixpkgs.nixlore.dev>
In-Reply-To: <573274@nixpkgs.nixlore.dev>
References: <573274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573274#issuecomment-6137937493
X-GitHub-Login: amz-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @davidak, I understand your frustration. I encountered similar issues on NixOS 26.05, if you want please try out the nixos-unstable (with pantheon) in the URL below:

https://github.com/amz-x/nixpkgs/tree/nixos-unstable-pantheon

Nix Flake:
```
nixpkgs.url = "github:amz-x/nixpkgs?ref=nixos-unstable-pantheon";
```

Note: It has a VRR feature which is not available upstream.
