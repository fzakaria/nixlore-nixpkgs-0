From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud-client: 34.0.4 -> 35.0.0
Date: Wed, 14 Oct 2026 10:58:04 +0000
Message-ID: <569426.c6166794656@nixpkgs.nixlore.dev>
In-Reply-To: <569426@nixpkgs.nixlore.dev>
References: <569426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569426#issuecomment-6166794656
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We kinda need a module with

```
environment.etc."xdg/openvfs/config.json".source = "${pkgs.openvfs}/etc/xdg/openvfs/config.json";
```

otherwise file explorer don't really work with this.
