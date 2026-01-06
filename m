From: "mipmip" <mipmip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iwlwifi: firmware load issues; wifi interface not appearing in nmcli
Date: Tue, 06 Jan 2026 22:37:07 +0000
Message-ID: <454246.c3716614454@nixpkgs.nixlore.dev>
In-Reply-To: <454246@nixpkgs.nixlore.dev>
References: <454246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454246#issuecomment-3716614454
X-GitHub-Login: mipmip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixed it for me:
```
boot.kernelModules = [ "iwlwifi" ];
hardware.enableRedistributableFirmware = true;
```
