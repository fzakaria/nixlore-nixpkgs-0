From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Electron 41 EOL
Date: Sun, 30 Aug 2026 13:44:02 +0000
Message-ID: <555100.c5469045845@nixpkgs.nixlore.dev>
In-Reply-To: <555100@nixpkgs.nixlore.dev>
References: <555100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555100#issuecomment-5469045845
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* `actual-client`: Not backportable because the package doesn't exist in `nixos-26.05`
* `ente-desktop`: https://github.com/NixOS/nixpkgs/pull/557792
* `sharedown`: Manual backport https://github.com/NixOS/nixpkgs/pull/558034
* `vrcx`: Backported at https://github.com/NixOS/nixpkgs/pull/555516
* `ytdownloader`: Manual backport https://github.com/NixOS/nixpkgs/pull/558029
