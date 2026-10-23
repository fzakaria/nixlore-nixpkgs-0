From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixman: enable strictDeps, enable structuredAttrs
Date: Fri, 23 Oct 2026 20:55:17 +0000
Message-ID: <577027.c6374556030@nixpkgs.nixlore.dev>
In-Reply-To: <577027@nixpkgs.nixlore.dev>
References: <577027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577027#issuecomment-6374556030
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:eyes: 
```
--- /nix/store/sx5c1js6j4l1dazaard3brkdjywvdpwv-pixman-0.46.4
+++ /nix/store/n563kdihxh7g5l48ynkrqby3lwmj77bs-pixman-0.46.4
│   --- /nix/store/sx5c1js6j4l1dazaard3brkdjywvdpwv-pixman-0.46.4/lib
├── +++ /nix/store/n563kdihxh7g5l48ynkrqby3lwmj77bs-pixman-0.46.4/lib
│ │   --- /nix/store/sx5c1js6j4l1dazaard3brkdjywvdpwv-pixman-0.46.4/lib/libpixman-1.so.0.46.4
│ ├── +++ /nix/store/n563kdihxh7g5l48ynkrqby3lwmj77bs-pixman-0.46.4/lib/libpixman-1.so.0.46.4
│ │┄ File has been modified after NT_GNU_BUILD_ID has been applied.
│ │ ├── readelf --wide --notes {}
│ │ │ @@ -1,8 +1,8 @@
│ │ │  
│ │ │  Displaying notes found in: .note.gnu.build-id
│ │ │    Owner                Data size 	Description
│ │ │ +  GNU                  0x00000014	NT_GNU_BUILD_ID (unique build ID bitstring)	   Build ID: 9cfc70da6f2b51427252f43d93a30545757cce0e
│ │ │ -  GNU                  0x00000014	NT_GNU_BUILD_ID (unique build ID bitstring)	   Build ID: 3330350f204611572cfbd18942a31bb948b08ecc
│ │ │  
│ │ │  Displaying notes found in: .note.gnu.property
│ │ │    Owner                Data size 	Description
│ │ │    GNU                  0x00000020	NT_GNU_PROPERTY_TYPE_0	     Properties: x86 feature used: x86, MMX, XMM, x86 ISA used: x86-64-baseline, x86-64-v2
│ │   --- /nix/store/sx5c1js6j4l1dazaard3brkdjywvdpwv-pixman-0.46.4/lib/pkgconfig
│ ├── +++ /nix/store/n563kdihxh7g5l48ynkrqby3lwmj77bs-pixman-0.46.4/lib/pkgconfig
│ │ │   --- /nix/store/sx5c1js6j4l1dazaard3brkdjywvdpwv-pixman-0.46.4/lib/pkgconfig/pixman-1.pc
│ │ ├── +++ /nix/store/n563kdihxh7g5l48ynkrqby3lwmj77bs-pixman-0.46.4/lib/pkgconfig/pixman-1.pc
│ │ │ @@ -1,9 +1,9 @@
│ │ │ -prefix=/nix/store/sx5c1js6j4l1dazaard3brkdjywvdpwv-pixman-0.46.4
│ │ │ -includedir=/nix/store/sx5c1js6j4l1dazaard3brkdjywvdpwv-pixman-0.46.4/include
│ │ │ +prefix=/nix/store/n563kdihxh7g5l48ynkrqby3lwmj77bs-pixman-0.46.4
│ │ │ +includedir=/nix/store/n563kdihxh7g5l48ynkrqby3lwmj77bs-pixman-0.46.4/include
│ │ │  libdir=${prefix}/lib
│ │ │  
│ │ │  Name: Pixman
│ │ │  Description: The pixman library (version 1)
│ │ │  Version: 0.46.4
│ │ │  Libs: -L${libdir} -lpixman-1
│ │ │  Libs.private: -lm -pthread
```
