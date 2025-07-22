From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openmsx
Date: Tue, 22 Jul 2025 14:46:19 +0000
Message-ID: <427150.c3103117744@nixpkgs.nixlore.dev>
In-Reply-To: <427150@nixpkgs.nixlore.dev>
References: <427150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427150#issuecomment-3103117744
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume it was built using an older gcc version, because when I replaced `stdenv` with `gcc13Stdenv`, the program builds and runs successfully.

https://github.com/user-attachments/assets/56236673-34a6-4ecc-a6bb-92293b829511
