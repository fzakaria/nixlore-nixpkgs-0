From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.11] element-{web,desktop}: 1.12.10 -> 1.12.14
Date: Mon, 13 Apr 2026 13:42:17 +0000
Message-ID: <508571.c4236827026@nixpkgs.nixlore.dev>
In-Reply-To: <508571@nixpkgs.nixlore.dev>
References: <508571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508571#issuecomment-4236827026
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, `stripDebugList` was added in https://github.com/NixOS/nixpkgs/commit/bf259ea370b19600ef0b361c4af58cc829abf1c6 which has not been backported to 25.11. It's not needed.
