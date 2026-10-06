From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydrascale: init at 1.8.2; nixos/hydrascale: init
Date: Tue, 06 Oct 2026 21:52:07 +0000
Message-ID: <569707.c6026123827@nixpkgs.nixlore.dev>
In-Reply-To: <569707@nixpkgs.nixlore.dev>
References: <569707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569707#issuecomment-6026123827
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@djmaze just added 4 options:
```
 services.hydrascale = {
  enable = ...;
  package = ...;
  tailscalePackage = ...;
  settings = ...;
 };
```
