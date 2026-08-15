From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: deno: Cannot load SQLite
Date: Sat, 15 Aug 2026 16:30:08 +0000
Message-ID: <550181.c5303163500@nixpkgs.nixlore.dev>
In-Reply-To: <550181@nixpkgs.nixlore.dev>
References: <550181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550181#issuecomment-5303163500
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I oriented the de-vendoring attempt on the Arch Linux package, I tested this bug in a container, and it exists there as well...
I'm not deep enough into the nits there, but shouldn't this library check if the symbols are already available and avoid the load one way or another if they are also available? (Yes, deno often has no dynamic libraries except libc)

Edit: the deno build for Termux (Android) also links a dynamic sqlite library.

https://github.com/user-attachments/assets/9db11b95-1b68-4cd7-b7af-804531379502
