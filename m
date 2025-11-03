From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doxygen: fix linker errors in darwin build
Date: Mon, 03 Nov 2025 21:53:22 +0000
Message-ID: <458211.c3482744160@nixpkgs.nixlore.dev>
In-Reply-To: <458211@nixpkgs.nixlore.dev>
References: <458211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458211#issuecomment-3482744160
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

doxygen also changed it upstream for cygwin/mingw, in a commit after 1.15.0: https://github.com/doxygen/doxygen/blob/0c58048621a184383b6072bf0ec47aa97be8e5c6/CMakeLists.txt#L40-L46
