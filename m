From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/blueman: blueman-applet systemd unit fails with bad-setting
Date: Tue, 05 May 2026 10:58:11 +0000
Message-ID: <514705.c4378598574@nixpkgs.nixlore.dev>
In-Reply-To: <514705@nixpkgs.nixlore.dev>
References: <514705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514705#issuecomment-4378598574
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue appears even without home-manager, as nixpkgs has the same conflict between the included unit file and the overrides set by the added `withApplet` option:
```
blueman-applet.service: Service has more than one ExecStart= setting, which is only allowed for Type=oneshot services. Refusing.
```
