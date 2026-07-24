From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastmail-desktop: 1.4.0 -> 1.7.0 (linux), 1.7.1 (darwin)
Date: Fri, 24 Jul 2026 23:20:01 +0000
Message-ID: <544808.c5075475415@nixpkgs.nixlore.dev>
In-Reply-To: <544808@nixpkgs.nixlore.dev>
References: <544808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544808#issuecomment-5075475415
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I managed to shrink the package-lock while keeping the workaround alive, that way we won't have to check in a 3000 line package-lock.json

edit: e19e4fabbe4896b526ddc47337e9afc993cd548b seems to work fine for me locally on both x86_64-linux and aarch64-linux
