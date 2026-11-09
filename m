From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] profile-sync-daemon: 6.50 -> 7.04
Date: Mon, 09 Nov 2026 04:04:29 +0000
Message-ID: <571950.c6731950532@nixpkgs.nixlore.dev>
In-Reply-To: <571950@nixpkgs.nixlore.dev>
References: <571950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571950#issuecomment-6731950532
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can also run into issues with the overlayfs default limit of 2GB of data. The following tweaks that limit.

```
  services.logind.settings.Login = {
    RuntimeDirectorySize = "4G";
  }; 
```
