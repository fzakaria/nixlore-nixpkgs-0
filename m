From: "Kruziikrel13" <Kruziikrel13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Backport_to_Stable:_grayjay_5_=E2=86=92_9?=
Date: Sun, 26 Oct 2025 01:18:19 +0000
Message-ID: <448090.c3447916251@nixpkgs.nixlore.dev>
In-Reply-To: <448090@nixpkgs.nixlore.dev>
References: <448090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448090#issuecomment-3447916251
X-GitHub-Login: Kruziikrel13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@no-ej this has been backported now. but also worth noting that while it get's stuck on this, it is still doing stuff. So you likely can build version 9.

```
https://git-lfs.github.com/spec/v1 is not a valid attribute name: prebuilt/.gitattributes:1
sha256:c1053553fbff49e3bc136efcf3612ab3639baec7914fa407472a8e74b440ff4d is not a valid attribute name: prebuilt/.gitattributes:2
```
Turns out you just have to give it loads and loads of time.

Unfortunately due to Grayjay's license, I think we can't have a built grayjay cached on Hydra so all users have to build it locally on their machines.
