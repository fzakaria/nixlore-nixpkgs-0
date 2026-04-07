From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] simplyplural-cli: init at 0.1.1
Date: Tue, 07 Apr 2026 15:43:38 +0000
Message-ID: <499520.rc3046176016@nixpkgs.nixlore.dev>
In-Reply-To: <499520@nixpkgs.nixlore.dev>
References: <499520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499520#discussion_r3046176016
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simplyplural-cli/package.nix b/pkgs/by-name/si/simplyplural-cli/package.nix

```suggestion
  dependencies = with python3Packages; [
    requests
    websockets
  ];
```
