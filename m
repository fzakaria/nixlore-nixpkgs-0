From: "Sewer56" <Sewer56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: add FHS support
Date: Thu, 22 Jan 2026 16:33:58 +0000
Message-ID: <431116.c3785370208@nixpkgs.nixlore.dev>
In-Reply-To: <431116@nixpkgs.nixlore.dev>
References: <431116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431116#issuecomment-3785370208
X-GitHub-Login: Sewer56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually bumped because a new Nix user today tried using the copilot plugin, from the `nix-community` project (they pinged me)

```nix
{ pkgs, nix-jetbrains-plugins, ... }:
{
  environment.systemPackages = [
    (nix-jetbrains-plugins.lib.buildIdeWithPlugins pkgs pkgs.jetbrains.phpstorm [
      "com.github.copilot"
    ])
  ];
}
```

And found that it didn't quite work for them without a FHS environment.
Not sure why at the moment.
