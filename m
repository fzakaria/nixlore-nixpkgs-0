From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zandronum, zandronum-server: 3.1.0 -> 3.2.1
Date: Mon, 20 Oct 2025 11:29:47 +0000
Message-ID: <453636.r3356136273@nixpkgs.nixlore.dev>
In-Reply-To: <453636@nixpkgs.nixlore.dev>
References: <453636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453636#pullrequestreview-3356136273
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> If anyone is able to fix the issues related to fluidsynth or fmodex, please let me know or feel free to open a separate PR to address it later.

Probably can't be easily fixed. Zandronum uses ancient Fluidsynth. The [Flatpak pulls version 1.1.11](https://github.com/flathub/com.zandronum.Zandronum/blob/35ca77e9695990db37668d60a572d067acde0286/com.zandronum.Zandronum.yaml#L76). I think the fix is just wait for upstream to address it.

Regarding the package, it's working as expected, but I am seeing this in the logs:
```
/nix/store/vs8nsyk4g4cyz9w5qnh7ybf99dgw4f0k-zandronum-3.2.1/bin/zandronum: line 2: warning: setlocale: LC_ALL: cannot change locale (C=): No such file or directory
/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/bash: warning: setlocale: LC_ALL: cannot change locale (C=): No such file or directory
Zandronum 3.2.1 - -300101-0000 - SDL version
Compiled on Jan  1 1980
```

Probably not a big deal, but just wanted to note it.

Reviewed-by: keenanweaver <keenanweaver@users.noreply.github.com>
