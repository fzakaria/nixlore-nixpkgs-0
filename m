From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openscap: discover built-in plugins (like SCE)
Date: Sat, 15 Nov 2025 12:40:45 +0000
Message-ID: <461893.c3536453356@nixpkgs.nixlore.dev>
In-Reply-To: <461893@nixpkgs.nixlore.dev>
References: <461893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461893#issuecomment-3536453356
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Root cause; hardcoded `PATH=` 

https://github.com/OpenSCAP/openscap/commit/f4c30de885958a656625eca4ed460ee67d95d586

Why they would do that in the first place is beyond me :shrug:
