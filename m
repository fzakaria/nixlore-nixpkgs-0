From: "c2fc2f" <c2fc2f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modular-services: add portable `process.environment`
Date: Sat, 25 Jul 2026 00:19:21 +0000
Message-ID: <518860.c5075791315@nixpkgs.nixlore.dev>
In-Reply-To: <518860@nixpkgs.nixlore.dev>
References: <518860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518860#issuecomment-5075791315
X-GitHub-Login: c2fc2f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this merge, I have this:

```bash
       error: function 'anonymous lambda' called with unexpected argument 'lib'
       at «github:nixos/nixpkgs/ec830498ebdf7052e3ce91646d09ae7b43313384?narHash=sha256-A2KfwKftvyG1%2BE%2Bmr1Fh/Q0rM6tQbCq4pB7sRbd/Q5c%3D»/nixos/modules/system/service/systemd/service.nix:4:1:
            3| # This makes service modules self-contained, allowing mixing of Nixpkgs versions.
            4| { pkgs }:
             | ^
            5|
```
