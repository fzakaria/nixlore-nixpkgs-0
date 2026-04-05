From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: 2025.3 -> 2026.1.1
Date: Sun, 05 Apr 2026 17:28:19 +0000
Message-ID: <506422.c4189233951@nixpkgs.nixlore.dev>
In-Reply-To: <506422@nixpkgs.nixlore.dev>
References: <506422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506422#issuecomment-4189233951
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, that's good.

The change doesn't meet the criteria for "[acceptable for release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases)", or at least it's not clear it does. In the past sometimes changes were backported, sometimes not, but since recently I try to minimize backports and follow that list of criteria more strictly. The stable NixOS channels are supposed to be that: stable - potentially breaking updates are against the spirit of that. There are a few execeptions:

> In addition, major package version updates with breaking changes are also acceptable for:
>
>   ✔️ Services that would fail without up-to-date client software, such as spotify, steam, and discord
>   ✔️ Security critical applications, such as firefox and chromium

But strictly speaking, I would argue that the JetBrains IDEs do not fit into either of these categories, even though the second part is debatable. Last time there was a CVE for PyCharm we just backported only PyCharm, since JetBrains doesn't release patches for old IDEs.
