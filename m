From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrkflw: 0.7.3 -> 0.8.0
Date: Fri, 24 Apr 2026 18:56:23 +0000
Message-ID: <512536.c4315569927@nixpkgs.nixlore.dev>
In-Reply-To: <512536@nixpkgs.nixlore.dev>
References: <512536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512536#issuecomment-4315569927
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a pitty we are almost there we might also have to allow the FSEvents

```nix
sandboxProfile = ''
  (allow mach-lookup
   (global-name "com.apple.FSEvents")
   (com.apple.SystemConfiguration.configd)
'';
```
similarly to how its set up for [nodejs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/web/nodejs/nodejs.nix#L564)
