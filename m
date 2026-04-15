From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xfce4-settings: enable strictDeps
Date: Wed, 15 Apr 2026 15:12:42 +0000
Message-ID: <509698.c4253238733@nixpkgs.nixlore.dev>
In-Reply-To: <509698@nixpkgs.nixlore.dev>
References: <509698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509698#issuecomment-4253238733
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like wayland support is disabled with this PR (we do ship a xfce4-wayland session with labwc so we do prefer to have that enabled :joy:  ).

```
$ nix log /nix/store/56j1r5ap3hymwssz05293sp05w74w0wv-xfce4-settings-4.20.4 | grep Wayland
checking if the Wayland windowing system is enabled... dependencies missing: wayland-scanner >= 1.20
* Wayland Support:                  no
```

Do you also mind explain why bashNonInteractive is needed?
