From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espanso: 2.2-unstable-2024-05-14 -> 2.3
Date: Tue, 23 Sep 2025 19:41:57 +0000
Message-ID: <443247.r3259369948@nixpkgs.nixlore.dev>
In-Reply-To: <443247@nixpkgs.nixlore.dev>
References: <443247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443247#pullrequestreview-3259369948
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hmmm, still not working when run from the binary. Attempting to open the app bundle fails:
```
$ open result/Applications/Espanso.app/
The application cannot be opened for an unexpected reason, error=Error Domain=RBSRequestErrorDomain Code=5 "Launch failed." UserInfo={NSLocalizedFailureReason=Launch failed., NSUnderlyingError=0x9a101c870 {Error Domain=NSPOSIXErrorDomain Code=162 "Unknown error: 162" UserInfo={NSLocalizedDescription=Launchd job spawn failed}}}
```
From the crash log:
```
Binary Images:
       0x105534000 -        0x1055d3fff dyld_path_missing (*) <abfd3247-50ac-3c8e-b72a-83710166e982> /dyld_path_missing
       0x104408000 -        0x104e03fff main_executable_path_missing (*) <9c134732-3052-3b63-ae5d-b761d68db6c7> /main_executable_path_missing
               0x0 - 0xffffffffffffffff ??? (*) <00000000-0000-0000-0000-000000000000> ???
```
