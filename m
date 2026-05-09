From: "Plamper" <Plamper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/plasma6: Auto rotate screen does not work
Date: Sat, 09 May 2026 21:48:00 +0000
Message-ID: <518448.c4413746358@nixpkgs.nixlore.dev>
In-Reply-To: <518448@nixpkgs.nixlore.dev>
References: <518448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518448#issuecomment-4413746358
X-GitHub-Login: Plamper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
2 - felix (1000)
  Since: Sat 2026-05-09 23:06:56 CEST; 37min ago
  State: active
 Leader: 6738 (.plasmalogin-he)
   Seat: seat0; vc2
    TTY: tty2
 Remote: no
Service: plasmalogin
   Type: wayland
  Class: user
Desktop: KDE
   Idle: no
   Unit: session-2.scope
         ├─6738 /nix/store/mifrmcsy90kd82lyj21imblbkfyczikk-plasma-login-manager-6.6.4/libexec/plasmalogin-helper --socket /tmp/plasmalogin-auth-f5035741-9363-4f16-a7ae-c908cf3abb56 --id 1 --start "/nix/store/3wc6fkw8wmmq7ph37wsgl9pxisdbf>
         ├─6948 /nix/store/9awxi14xfv850q0vj907milsmywr70my-kwallet-6.25.0/bin/ksecretd --pam-login 13 14
         └─6949 /nix/store/3wc6fkw8wmmq7ph37wsgl9pxisdbfjwp-plasma-workspace-6.6.4/bin/startplasma-wayland

May 09 23:06:56 notebook systemd[1]: Started Session 2 of User felix.
May 09 23:06:56 notebook plasmalogin-helper[6945]: pam_kwallet5: final socket path: /run/user/1000/kwallet5.socket
May 09 23:06:56 notebook plasmalogin-helper[6949]: Jumping to VT 2
May 09 23:06:56 notebook plasmalogin-helper[6949]: VT mode didn't need to be fixed
May 09 23:07:00 notebook ksecretd[6948]: Failed to register with host portal QDBusError("org.freedesktop.portal.Error.Failed", "Could not register app ID: Connection already associated with an application ID")
May 09 23:32:48 notebook systemd[1]: session-2.scope: Unit now frozen-by-parent.
May 09 23:34:21 notebook systemd[1]: session-2.scope: Unit now thawed.

```

Seems like ksecret has a similar problem...
