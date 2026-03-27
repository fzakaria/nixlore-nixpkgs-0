From: "sjagoe" <sjagoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/unifi: shutdown very slow due to mongodb
Date: Fri, 27 Mar 2026 19:18:10 +0000
Message-ID: <502333.c4144724619@nixpkgs.nixlore.dev>
In-Reply-To: <502333@nixpkgs.nixlore.dev>
References: <502333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502333#issuecomment-4144724619
X-GitHub-Login: sjagoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also just come across this after upgrading to unifi 10.1.89 from unstable (to fix the recent CVEs in 9.5.x from NixOS 25.11). 

I only pulled in the unifi package from unstable, and using mongodb 7.0 from 25.11. This is the same mongodb build that was working fine with unifi 9.5.x from 25.11.

```
  services.unifi = {
    enable = true;
    unifiPackage = unstable.unifi;
    mongodbPackage = pkgs.mongodb-7_0;
  };
```
