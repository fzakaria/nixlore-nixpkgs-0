From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nvidia-x11:_CVE=E2=80=912025=E2=80=9123277_/_CVE=E2=80=9120?= =?utf-8?q?25=E2=80=9123278_/_CVE=E2=80=912025=E2=80=9123279_/_CVE?= =?utf-8?q?=E2=80=912025=E2=80=9123286?=
Date: Tue, 29 Jul 2025 19:06:14 +0000
Message-ID: <429277.c3133706034@nixpkgs.nixlore.dev>
In-Reply-To: <429277@nixpkgs.nixlore.dev>
References: <429277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429277#issuecomment-3133706034
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made a PR to have this addressed: https://github.com/NixOS/nixpkgs/pull/429436

On closer review it looks like only "CVE-2025-23286" is relevant.
- "CVE-2025-23279" affects the .run installer, which our builder doesn't use and is sandboxed by nix.
- "CVE-2025-23277, CVE-2025-23278, CVE-2025-23279" affect the vGPU drivers, which we don't package.
