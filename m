From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple-sdk: add license to be in complaince
Date: Thu, 08 Jan 2026 13:23:10 +0000
Message-ID: <477742.c3723862857@nixpkgs.nixlore.dev>
In-Reply-To: <477742@nixpkgs.nixlore.dev>
References: <477742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477742#issuecomment-3723862857
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> software update catalogue

**WARNING: I am not a lawyer, and this is not legal advice!**

I found a better license agreement here: https://www.apple.com/legal/sla/docs/xcode.pdf that seems to clear about the API's. I think I found potentially the wrong link, but this is very similar. Under 2.7 it says this:
```
2.7 Restrictions; No Other Permitted Uses
The grants set forth in this Agreement do not permit You to, and You agree not to, install, use or run the
Apple Software or Apple Services on any non-Apple-branded computer or device, or to enable others to
do so. This Agreement does not allow the Apple Software or Services to be made available over a
network where they could be run or used by multiple computers at the same time, unless otherwise
Page 5 of 15
expressly permitted in writing by Apple. Further, unless otherwise expressly permitted by Apple in
writing, You agree not to rent, lease, lend, upload to or host on any website or server, sell, redistribute,
or sublicense the Apple Software and Apple Services, in whole or in part, or to enable others to do so.
You may not use the Apple Software and Apple Services for any purpose not expressly permitted by this
Agreement. You may not and You agree not to, or to enable others to, copy (except as expressly
permitted under this Agreement), decompile, reverse engineer, disassemble, attempt to derive the
source code of, modify, decrypt, or create derivative works of the Apple Software or Services
```

The `swcdn.apple.com` url I am not sure if it's governed by "this license".

And also under 2.5 it still says to still provide the notice:
```
2.5 Copies
You agree to retain and reproduce in full the Apple copyright, disclaimers and other proprietary notices
in all copies of the Apple Software that You are permitted to make under this Agreement. For clarity,
You may copy only the entire package or piece of the Apple Software and Services in its entirety and
only for use as permitted herein. You may not alter the Apple Software or Services in any way in such
copy, e.g., You are expressly prohibited from separately using the Apple SDKs or attempting to run any
part of the Apple Software on non-Apple-branded hardware. Images contained in the Documentation
may not be separately copied or used outside of the Documentation.
```

Under the definition under section 1 it defines apple-sdk as this:
```
“Apple SDKs” means the macOS SDK, and the Apple-proprietary Software Development Kits (SDKs)
provided hereunder, including but not limited to header files, APIs, libraries, simulators, and software
(source code and object code) labeled as part of the iOS SDK, watchOS SDK, iPadOS SDK, tvOS SDK
and/or visionOS SDK and included in the Xcode Developer Tools package for purposes of targeting
Apple-branded products running iOS, watchOS, iPadOS, tvOS or visionOS.
```

Quote: **including but not limited to header files, APIs, libraries, simulators, and software
(source code and object code)** Is a bit concerning. Idk if this is still considered fair use if your agreeing to it before installing.
