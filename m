From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: fix regression, propagating too much
Date: Sat, 01 Nov 2025 04:15:52 +0000
Message-ID: <457424.c3475742510@nixpkgs.nixlore.dev>
In-Reply-To: <457424@nixpkgs.nixlore.dev>
References: <457424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457424#issuecomment-3475742510
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd be really confused if this change removed the reference magically from the binary, because it was embedded in the .nv_fatbin section in the ELF

In Nixpkgs we sometimes have to open ourselves up to extreme possibilities

https://github.com/user-attachments/assets/56cb0846-6216-485b-a456-58e27d0308d9
