From: "SirBerg" <SirBerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volanta: 1.18.1 -> 1.19.2
Date: Sun, 29 Nov 2026 20:10:48 +0000
Message-ID: <595149.rc4732972859@nixpkgs.nixlore.dev>
In-Reply-To: <595149.patch.530033600b0c@nixpkgs.nixlore.dev>
References: <595149@nixpkgs.nixlore.dev> <595149.patch.530033600b0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595149#discussion_r4732972859
X-GitHub-Login: SirBerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/volanta/package.nix b/pkgs/by-name/vo/volanta/package.nix

```suggestion
      LATEST_YML=$(curl --fail --silent --user-agent "Mozilla/5.0 (X11; Linux x86_64) Gecko/20100101 Firefox/160.0" https://api.volanta.app/api/v1/ClientUpdate/latest-linux.yml)
```
Thanks for your patch! Didn't notice this was failing to build. Can you add this to your patch as well so the updateScript also continues to work?
