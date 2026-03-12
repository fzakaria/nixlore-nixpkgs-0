From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fwupd: 2.0.19 -> 2.1.1
Date: Thu, 12 Mar 2026 16:15:33 +0000
Message-ID: <494991.c4048049212@nixpkgs.nixlore.dev>
In-Reply-To: <494991@nixpkgs.nixlore.dev>
References: <494991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494991#issuecomment-4048049212
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

USB firmware update still works, get-devices still works.

```
> sudo ./result/bin/fwupdtool --version
Loading…                 [************************************** ]
compile   info.libusb                   1.0.29
compile   org.freedesktop.fwupd         2.1.1
compile   com.hughsie.libxmlb           0.3.25
compile   com.hughsie.libjcat           0.2.3
runtime   com.hughsie.libxmlb           0.3.25
runtime   com.hughsie.libjcat           0.2.3
runtime   org.kernel                    6.19.2
runtime   org.freedesktop.fwupd         2.1.1

> sudo ./result/bin/fwupdtool reinstall ce9c74e0-6c5e-5f98-821f-566c1a5c3048
Loading…                 [************************************** ]
Selected device: Laptop Webcam Module (2nd Gen)
Waiting…                 [***************************************]
```

Haven't tried a BIOS update yet.
