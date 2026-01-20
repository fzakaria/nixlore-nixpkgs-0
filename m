From: "mateowoetam" <mateowoetam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rocmPackages.rpp-opencl: is broken, fails to build.
Date: Tue, 20 Jan 2026 17:07:59 +0000
Message-ID: <481463.c3774003434@nixpkgs.nixlore.dev>
In-Reply-To: <481463@nixpkgs.nixlore.dev>
References: <481463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481463#issuecomment-3774003434
X-GitHub-Login: mateowoetam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

but the thing is the game run through Prism Launcher with the mod works fine, the log I showed you before is of a standalone Fabric server I'm running with
 ```
#!/bin/sh
java -Xms512M -Xmx16G -jar server.jar nogui
```
 it it's own directory.
I'm not sure if there's a java argument I could pass here to make it see it, or if I need to make this an upstream issue in the C2ME mod instead?
