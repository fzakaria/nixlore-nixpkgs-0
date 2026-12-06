From: "Niedzwiedzw" <Niedzwiedzw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: aggregateModules fails when external kernel modules lack .ko.cer files
Date: Sun, 06 Dec 2026 21:06:06 +0000
Message-ID: <575192.c7464941186@nixpkgs.nixlore.dev>
In-Reply-To: <575192@nixpkgs.nixlore.dev>
References: <575192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575192#issuecomment-7464941186
X-GitHub-Login: Niedzwiedzw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 linuxPackages.mwprocapture is also affected on NixOS 26.11, nixpkgs dd3cfca, kernel 6.18.66. With hardware.mwProCapture.enable = true;, building config.system.modulesTree fails with cat: updates/ProCapture.ko.cer: No such file or directory.
 appending kernelFinal.kernelModuleMakeFlags to the package’s existing makeFlags makes the same module-tree build succeed.
