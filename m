From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-runner: 3.0.5 -> 3.0.6
Date: Fri, 12 Sep 2025 18:44:30 +0000
Message-ID: <439352.c3286456973@nixpkgs.nixlore.dev>
In-Reply-To: <439352@nixpkgs.nixlore.dev>
References: <439352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439352#issuecomment-3286456973
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > No longer depends on `ki18n`
> 
> How so? [`CMakeLists.txt` still declares it](https://github.com/alex1701c/JetBrainsRunner/blob/3.0.6/CMakeLists.txt#L29). The package does build without it included explicitly, but I imagine only because it's pulled in implicitly by other inputs.

Huh, I must looked at the wrong diff.
