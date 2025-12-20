From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.clang-tools: add support for -cxx-isystem
Date: Sat, 20 Dec 2025 12:20:47 +0000
Message-ID: <462747.c3677779699@nixpkgs.nixlore.dev>
In-Reply-To: <462747@nixpkgs.nixlore.dev>
References: <462747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462747#issuecomment-3677779699
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has to go through staging due to the number of rebuilds it would cause.

If you really need the fix, you can try using the staging-next branch. Note that some of the packages you use may not have been built yet.
