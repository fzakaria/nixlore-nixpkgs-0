From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake3: init at 3.31.7
Date: Fri, 10 Oct 2025 08:32:37 +0000
Message-ID: <450570.c3388871124@nixpkgs.nixlore.dev>
In-Reply-To: <450570@nixpkgs.nixlore.dev>
References: <450570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450570#issuecomment-3388871124
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, we're not doing this. Please fix the software that's affected - the fixes are in most cases trivial.

I guess the main use-case for this would've been older nix-shells, not packages in nixpkgs.

I agree that whenever possible we should update/patch packages to use CMake 4.x  
but CMake 3.x is not EOL and still receiving updates from CMake (e.g. recently-released 3.31.9)
