From: "mateowoetam" <mateowoetam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rocmPackages.rpp-opencl: is broken, fails to build.
Date: Tue, 20 Jan 2026 17:28:17 +0000
Message-ID: <481463.c3774095570@nixpkgs.nixlore.dev>
In-Reply-To: <481463@nixpkgs.nixlore.dev>
References: <481463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481463#issuecomment-3774095570
X-GitHub-Login: mateowoetam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that seems to have done the trick, I've added steam-run to my systemPackages and then changed the start.sh script to this:
```
#!/bin/sh
steam-run java -Xms512M -Xmx16G -jar server.jar nogui
```
and it runs flawlessly.
I wonder if there's any other way to run it, but for now I'm happy, thanks.
