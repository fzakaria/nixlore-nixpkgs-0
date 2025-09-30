From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-bin: init at 2.0.1
Date: Tue, 30 Sep 2025 07:53:58 +0000
Message-ID: <447265.c3350484279@nixpkgs.nixlore.dev>
In-Reply-To: <447265@nixpkgs.nixlore.dev>
References: <447265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447265#issuecomment-3350484279
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update script exist some error.

Change your manifest.json to version 2.0.0 then

You can try run `nix-shell maintainers/scripts/update.nix --argstr commit true --argstr package claude-code`

Then you'll see build error.

```
building '/nix/store/nyqa0l0yj8zhcjijfzazqsiw2l97rjlp-treefmt.drv'...
/nix/store/mq2r63cw2980d9zm33sw6vkf90pfcyxl-update-claude-code: line 20: nix-update: command not found
```
