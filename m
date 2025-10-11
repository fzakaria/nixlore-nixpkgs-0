From: "Kamillaova" <Kamillaova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rvvm: 0.6 -> 0.6-unstable-2025-10-02, add dramforever as maintainer, add updateScript
Date: Sat, 11 Oct 2025 13:03:57 +0000
Message-ID: <450920.c3393310427@nixpkgs.nixlore.dev>
In-Reply-To: <450920@nixpkgs.nixlore.dev>
References: <450920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450920#issuecomment-3393310427
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dramforever I have a mental backlog of changes to make before *updating to 0.7*. First thing that comes to mind to replacing SDL2 with SDL3. I'll write about other changes later.

Also, IMHO, there is not reason for building RVVM with both sdl and wayland/x11 support. But CC @LekKit.

And I think it would be great to clarify the actual meaning of licenses (esp because RVVM *fixed* it's licensing) - the `rvvm` binary is gpl3, the library is mpl20.
