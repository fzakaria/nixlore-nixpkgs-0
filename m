From: "Lunitur" <Lunitur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moonshine: init
Date: Sun, 16 Aug 2026 08:20:08 +0000
Message-ID: <544393.c5306504520@nixpkgs.nixlore.dev>
In-Reply-To: <544393@nixpkgs.nixlore.dev>
References: <544393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544393#issuecomment-5306504520
X-GitHub-Login: Lunitur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I trimmed the port list to essential only. Also added other requested changes. As for gamepad overlay not working - usb gamepads work fine but didn't test overlays explicitly.

> Should we also add the group and automatically add the group to the user?
> 
> ```
> moonshine-server[4874]:   Cannot acquire sleep inhibit: org.freedesktop.DBus.Error.InteractiveAuthorizationRequired: Access denied as the requested operation requires interactive authentication. However, interactive authentication has not been enabled by the calling program.
> moonshine-server[4874]:   Add your user to the 'moonshine' group: `sudo usermod -aG moonshine $USER`
> moonshine-server[4874]:   Then log out and back in.
> ```

This error goes away after reboot so I don't think change is needed.
