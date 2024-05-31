From: "LennyLizowzskiy" <LennyLizowzskiy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: floorp: unable to use gpu acceleration
Date: Fri, 31 May 2024 11:17:32 +0000
Message-ID: <315443.c2141807466@nixpkgs.nixlore.dev>
In-Reply-To: <315443@nixpkgs.nixlore.dev>
References: <315443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315443#issuecomment-2141807466
X-GitHub-Login: LennyLizowzskiy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you provide some more information about your system please? E.g. GPU, drivers would be most interesting.

AMD Ryzen 7 5800U and integrated GPU. Drivers were set up as per manual on the unofficial wiki page: https://nixos.wiki/wiki/AMD_GPU , also I'm using `nixos-hardware` module for AMD systems.
I will be able to provide you with link to the exact config when I will be able to sync it up with the remote config info on GitHub.

> Also, does Floorp log anything relevant when started via a shell?

```console
 floorp
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: glxtest: libpci missing (t=0.252429) [GFX1-]: glxtest: libpci missing
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: glxtest: libpci missing (t=0.252429) |[1][GFX1-]: glxtest: libEGL missing (t=0.252452) [GFX1-]: glxtest: libEGL missing
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: glxtest: libpci missing (t=0.252429) |[1][GFX1-]: glxtest: libEGL missing (t=0.252452) |[2][GFX1-]: glxtest: EGL test failed (t=0.252459) [GFX1-]: glxtest: EGL test failed
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: glxtest: libpci missing (t=0.252429) |[1][GFX1-]: glxtest: libEGL missing (t=0.252452) |[2][GFX1-]: glxtest: EGL test failed (t=0.252459) |[3][GFX1-]: No GPUs detected via PCI
 (t=0.252471) [GFX1-]: No GPUs detected via PCI
```

> Please also test with vanilla Firefox, as that might yield relevant information too.

It works without problems on the vanilla Firefox
