From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio: make it possible to use `impureEnvVars` for username and token
Date: Fri, 07 Aug 2026 16:54:12 +0000
Message-ID: <491792.c5219797981@nixpkgs.nixlore.dev>
In-Reply-To: <491792@nixpkgs.nixlore.dev>
References: <491792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491792#issuecomment-5219797981
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
> {
>   systemd.services.nix-daemon.serviceConfig.EnvironmentFile = "/path/to/env/file";
> }
> ```

Newer nix/lix versions also need 
```nix
{
  systemd.services."nix-daemon@".serviceConfig.EnvironmentFile = "/path/to/env/file";`
}
```
