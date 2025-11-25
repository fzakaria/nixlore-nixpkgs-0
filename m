From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] citrix_workspace: 25.05 -> 25.08.10
Date: Tue, 25 Nov 2025 15:51:27 +0000
Message-ID: <464965.c3576340437@nixpkgs.nixlore.dev>
In-Reply-To: <464965@nixpkgs.nixlore.dev>
References: <464965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464965#issuecomment-3576340437
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for tackling this... been using citrix for work and haven't had time / energy to update derivation to this new version. I'll try testing it soon. 

EDIT: doesn't seem to launch? I see the section that's supposed to be renaming the `.so` to match not sure why it's not detecting for me. 

```bash
./result/bin/selfservice
./result/bin/selfservice: /nix/store/li2pfjskp7ijvs29bx2077b6ggq42v0k-libjpeg-turbo-3.1.2/lib/libjpeg.so: version `LIBJPEG_8.0' not found (required by /nix/store/vx7ig0bqllwfxiiq7bdf1sfvlkc6vrrd-citrix-workspace-25.08.0.88/opt/citrix-icaclient/usr/lib/x86_64-linux-gnu/libwebkit2gtk-4.0.so.37)
```
