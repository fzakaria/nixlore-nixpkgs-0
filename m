From: "auscyber" <auscyber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] karabiner-elements: fix notarization for drivers, karabiner-dk: init at 6.2.0, kanata: Fix darwin drivers based on karabiner-elements, haskellPackages.kmonad: add output for darwinDriver
Date: Mon, 29 Sep 2025 03:46:38 +0000
Message-ID: <445407.c3344751202@nixpkgs.nixlore.dev>
In-Reply-To: <445407@nixpkgs.nixlore.dev>
References: <445407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445407#issuecomment-3344751202
X-GitHub-Login: auscyber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

theres the weird sourceVersion stuff here but thats because of this https://github.com/pqrs-org/Karabiner-DriverKit-VirtualHIDDevice/tree/main/dist and containing all past versions, the hash changes because the version changes, and when a program uses an old version, it can refer to it
