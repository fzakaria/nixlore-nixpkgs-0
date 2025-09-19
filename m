From: "Necoro" <Necoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/podman: Create user `containers`
Date: Fri, 19 Sep 2025 21:53:31 +0000
Message-ID: <444449.c3313956043@nixpkgs.nixlore.dev>
In-Reply-To: <444449@nixpkgs.nixlore.dev>
References: <444449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444449#issuecomment-3313956043
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@saschagrunert / @vdemeester / @SebTM / @zowoq Any opinions on that topic? I don't mind preparing a PR, but as I'm rather new to podman, I'd like to be sure to not miss anything.

In my local config, I've now created the user as
```nix
users.users.containers = {
      isSystemUser = true;
      autoSubUidGidRange = true;
      group = "containers";
    };
users.groups.containers = {};
```
