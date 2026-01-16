From: "deep4lpha" <deep4lpha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: usb-modeswitch: No longer contains systemd service
Date: Fri, 16 Jan 2026 20:08:13 +0000
Message-ID: <479790.c3761617740@nixpkgs.nixlore.dev>
In-Reply-To: <479790@nixpkgs.nixlore.dev>
References: <479790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479790#issuecomment-3761617740
X-GitHub-Login: deep4lpha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same here - cdc_ether usb dongle does not switch and usb_modeswitch gives same error:
```
 (udev-worker)[56806]: 1-2: '/nix/store/rj88ghx5v87blak6g0df4hhf41ki83v6-usb-modeswitch-2.6.2/lib/udev/usb_modeswitch '/1-2''(err) '/nix/store/rj88ghx5v87blak6g0df4hhf41ki83v6-usb-modeswitch-2.6.2/lib/udev/usb_modeswitch: line 66: basename: command not found'
 (udev-worker)[56806]: 1-2: '/nix/store/rj88ghx5v87blak6g0df4hhf41ki83v6-usb-modeswitch-2.6.2/lib/udev/usb_modeswitch '/1-2''(err) '/nix/store/rj88ghx5v87blak6g0df4hhf41ki83v6-usb-modeswitch-2.6.2/lib/udev/usb_modeswitch: line 66: [: =: unary operator expected'
...
```
