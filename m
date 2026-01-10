From: "statusfailed" <statusfailed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos no longer boots since kernel 6.17
Date: Sat, 10 Jan 2026 22:40:53 +0000
Message-ID: <449939.c3733637996@nixpkgs.nixlore.dev>
In-Reply-To: <449939@nixpkgs.nixlore.dev>
References: <449939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449939#issuecomment-3733637996
X-GitHub-Login: statusfailed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@max06 here's everything that didn't work:
 
- 6.12 with 25.11 
- 6.18.3 (latest) with 25.11 
- 6.18.2 with 25.05 doesn't work (I *think* this was the kernel from nixpkgs `5e90d1ff10fc39e0eae61348e1e8eec9bed7cd23` but not 100% sure)

I haven't tried unstable at all

**EDIT**

wait, i forgot some key info: i got a couple lines of output when booting 6.12, but they only appeared for a second so I only got them partially from a blurry photo of my screen:

```
EFI stub: Loaded initrd from LINUX_EFI_INITRD_??_GUID device path
EFI stub: Measured initrd data ??? PCR 9
```

then screen went black & back to bootloader after a short delay again.
