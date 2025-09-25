From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espanso: 2.2-unstable-2024-05-14 -> 2.3
Date: Thu, 25 Sep 2025 14:29:30 +0000
Message-ID: <443247.c3334453114@nixpkgs.nixlore.dev>
In-Reply-To: <443247@nixpkgs.nixlore.dev>
References: <443247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443247#issuecomment-3334453114
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure, but maybe this helps - inspecting the binaries with `file` gives me the following:

The new version (2.2.7):

```bash
> file result/bin/espanso
result/bin/espanso: Mach-O 64-bit executable arm64
```
```bash
> file result/Applications/Espanso.app/Contents/MacOS/espanso
result/Applications/Espanso.app/Contents/MacOS/espanso: Mach-O universal binary with 1 architecture: [arm64:Mach-O 64-bit executable arm64]
result/Applications/Espanso.app/Contents/MacOS/espanso (for architecture arm64):        Mach-O 64-bit executable arm64
```

The old version (2.2-unstable-2024-05-14):

```bash
> file result/bin/espanso
result/bin/espanso: Mach-O 64-bit executable arm64
```

```bash
> file result/Applications/Espanso.app/Contents/MacOS/espanso
result/Applications/Espanso.app/Contents/MacOS/espanso: Mach-O 64-bit executable arm64
```
