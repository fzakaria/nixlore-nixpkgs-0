From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freeCAD: Crash on launch
Date: Sat, 01 Aug 2026 07:02:37 +0000
Message-ID: <544607.c5150309231@nixpkgs.nixlore.dev>
In-Reply-To: <544607@nixpkgs.nixlore.dev>
References: <544607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544607#issuecomment-5150309231
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/user-attachments/assets/1bccb807-f20d-4b61-8ac8-95e5af0d7b63
Indeed seems like it works. As much as i hate the clanker, this was a decent find.

Feel free to open the coin3d PR. Probably prefer `(lib.cmakeBool "USE_EXTERNAL_EXPAT" true)`, and look at whether there is other vendored dependencies. We don't like vendor deps for various reasons, so may as well clean up all of them.
