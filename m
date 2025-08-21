From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pybind11: catch -> catch2
Date: Thu, 21 Aug 2025 09:36:18 +0000
Message-ID: <431558.c3209759027@nixpkgs.nixlore.dev>
In-Reply-To: <431558@nixpkgs.nixlore.dev>
References: <431558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431558#issuecomment-3209759027
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

True, CMake tests are not launched. I've added a `postInstallCheck`, so we now have `All tests passed (1559 assertions in 17 test cases)`. Thanks !
