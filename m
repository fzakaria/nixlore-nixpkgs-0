From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twinejs: init at 2.11.1
Date: Thu, 09 Apr 2026 00:26:54 +0000
Message-ID: <507480.c4210596076@nixpkgs.nixlore.dev>
In-Reply-To: <507480@nixpkgs.nixlore.dev>
References: <507480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507480#issuecomment-4210596076
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About the executable name, the upstream decided the uncapitalized "twine" (as you can see in the binary release and also by running electron-builder yourself). I do not really like the idea of having package maintainers deciding the executable name when the upstream developer has already decided one because this has bad implications of inconsistencies. If there is a user that uses two pieces of software that happens to use the same executable name, it cannot be helped by package maintainers, and this may happen in any operating system. Users can only solve the conflict by writing a simple wrapper on their own. This is already much easier to do in Nix than most of other package managers.
