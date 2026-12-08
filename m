From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtorch-bin: fix passthru test with CMake 4
Date: Tue, 08 Dec 2026 11:59:58 +0000
Message-ID: <598931.c7516205635@nixpkgs.nixlore.dev>
In-Reply-To: <598931@nixpkgs.nixlore.dev>
References: <598931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598931#issuecomment-7516205635
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, bumped it to 3.10, and added the missing `project()` call in a separate commit, so CMake no longer warns about the test's CMakeLists.
