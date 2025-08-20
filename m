From: "tris203" <tris203@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roslyn-ls: pin net8/9 versions
Date: Wed, 20 Aug 2025 21:53:57 +0000
Message-ID: <435341.c3208194196@nixpkgs.nixlore.dev>
In-Reply-To: <435341@nixpkgs.nixlore.dev>
References: <435341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435341#issuecomment-3208194196
X-GitHub-Login: tris203
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Im testing like this, and this derivation gives me this error
```
nixpkgs on  dotnet-target-framework via 
❯ ./result/bin/Microsoft.CodeAnalysis.LanguageServer --stdio --logLevel=Information --extensionLogDirectory=/tmp
No usable version of libssl was found
[1]    966490 IOT instruction (core dumped)  ./result/bin/Microsoft.CodeAnalysis.LanguageServer --stdio
```
fy, this is the output from a master build
https://github.com/user-attachments/assets/8fa6ccb4-dd6f-4fc6-aa72-850f7adb06e7

EDIT: This appears to be just in non NixOS systems
