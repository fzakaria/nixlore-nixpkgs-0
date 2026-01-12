From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/programs.kdeconnect: bluetooth configuration incomplete
Date: Mon, 12 Jan 2026 22:31:54 +0000
Message-ID: <479507.c3740817119@nixpkgs.nixlore.dev>
In-Reply-To: <479507@nixpkgs.nixlore.dev>
References: <479507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479507#issuecomment-3740817119
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey :). Sorry for missing that in my report.

* Desktop environment: niriwm
* Login Manager: gdm (so standard accountservice I suppose?)
* `dbus-broker`

Regular `bluetoothctl` and `blueman-applet` are working without this additional dbus config.
