From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: 3.2.22 -> 3.2.24
Date: Fri, 03 Oct 2025 07:56:44 +0000
Message-ID: <448146.r3297868822@nixpkgs.nixlore.dev>
In-Reply-To: <448146@nixpkgs.nixlore.dev>
References: <448146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448146#pullrequestreview-3297868822
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- diff looks fine
- built passthru tests on `aarch64-linux`
- release notes mostly have windows/android/ios things and look fine
- built `python3Packages.pygame` on `aarch64-linux`, because release notes said something about changed color behavior and pygame tests are notoriously fiddly, but they seem to still succeed.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
