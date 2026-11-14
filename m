From: "Gordon01" <Gordon01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libopenshot: fix build on darwin
Date: Sat, 14 Nov 2026 11:28:52 +0000
Message-ID: <587660.c6876598115@nixpkgs.nixlore.dev>
In-Reply-To: <587660@nixpkgs.nixlore.dev>
References: <587660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587660#issuecomment-6876598115
X-GitHub-Login: Gordon01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a little caveat in demo:
```
nixpkgs on  pr-586971
❯ nix build .\#libopenshot-audio                                           

nixpkgs on  pr-586971 took 4s 
❯ ./result/bin/openshot-audio-demo 
dyld[80870]: Library not loaded: @rpath/libopenshot-audio.10.dylib
  Referenced from: <256C933C-C789-3A02-8778-0B2AFA8C6EF4> /nix/store/7r00am273vrw3qd5q4b0xadrklzivpjw-libopenshot-audio-1.0.1/bin/openshot-audio-demo
  Reason: no LC_RPATH's found
zsh: abort      ./result/bin/openshot-audio-demo
```
