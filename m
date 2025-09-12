From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-runner: 3.0.5 -> 3.0.6
Date: Fri, 12 Sep 2025 14:46:45 +0000
Message-ID: <439352.c3285585471@nixpkgs.nixlore.dev>
In-Reply-To: <439352@nixpkgs.nixlore.dev>
References: <439352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439352#issuecomment-3285585471
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No longer depends on `ki18n`

How so? [`CMakeLists.txt` still declares it](https://github.com/alex1701c/JetBrainsRunner/blob/3.0.6/CMakeLists.txt#L29). The package does build without it included explicitly, but I imagine only because it's pulled in implicitly by other inputs.
