From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epkowa: Allow to specify set of plugins
Date: Tue, 07 Oct 2025 14:02:28 +0000
Message-ID: <449498.c3377047402@nixpkgs.nixlore.dev>
In-Reply-To: <449498@nixpkgs.nixlore.dev>
References: <449498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449498#issuecomment-3377047402
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also just tried this with my scanner and it works as expected:
```nix
epkowa' = pkgs.epkowa.override {
  plugins = {
    inherit (pkgs.epkowa-plugins) x770;
  };
};

```
