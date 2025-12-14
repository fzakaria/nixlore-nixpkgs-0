From: "Ocramius" <Ocramius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: monado: segfault on startup
Date: Sun, 14 Dec 2025 16:27:22 +0000
Message-ID: <439075.c3651603822@nixpkgs.nixlore.dev>
In-Reply-To: <439075@nixpkgs.nixlore.dev>
References: <439075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439075#issuecomment-3651603822
X-GitHub-Login: Ocramius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hatch01 I just experienced this fault on vulkan:

```
Dec 14 17:19:38 ocramius-fw16 kernel: monado-service[27716]: segfault at 0 ip 00007f458ae01661 sp 00007f459ce5fa70 error 4 in libvulkan_radeon.so[190661,7f458acb9000+62f000] likely on CPU 9 (core 4, socket 0)
```

Is it related to your failure too? Do you remember what you had going on in your environment?
