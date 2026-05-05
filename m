From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/blueman: Add option to enable Blueman tray applet
Date: Tue, 05 May 2026 10:54:08 +0000
Message-ID: <475107.c4378573571@nixpkgs.nixlore.dev>
In-Reply-To: <475107@nixpkgs.nixlore.dev>
References: <475107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475107#issuecomment-4378573571
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@2hexed @SuperSandro2000 Please revert as this directly conflicts with the included systemd unit files (see #514705), at least on unstable:
```
blueman-applet.service: Service has more than one ExecStart= setting, which is only allowed for Type=oneshot services. Refusing.
```

Was this tested at all?
