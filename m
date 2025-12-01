From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacritty: Add versionCheckHook
Date: Mon, 01 Dec 2025 13:34:25 +0000
Message-ID: <464619.c3596578785@nixpkgs.nixlore.dev>
In-Reply-To: <464619@nixpkgs.nixlore.dev>
References: <464619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464619#issuecomment-3596578785
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks alacritty-graphics on my machine:
```
Did not find version 0.16.1-graphics in the output of the command /nix/store/6clpfgj80qjs886rgdr16vxs7vrvz6pw-alacritty-0.16.1-graphics/bin/alacritty --version
```
Same on the gha logs:
https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/19768542543/job/56647218349#step:6:1457
