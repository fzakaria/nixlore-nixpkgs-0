From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: kdePackages.powerdevil
Date: Tue, 02 Dec 2025 12:32:56 +0000
Message-ID: <467100.c3601806506@nixpkgs.nixlore.dev>
In-Reply-To: <467100@nixpkgs.nixlore.dev>
References: <467100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467100#issuecomment-3601806506
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The differences come from `./applets/brightness/main.qml:108` and `:172`, which have correspond to `Connections { target: screenBrightnessControl.displays }` and `Connections { target: screenBrightnessControl }`

Reported upstream as https://bugs.kde.org/show_bug.cgi?id=512867
