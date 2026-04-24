From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: packaging Hammerspoon source build
Date: Fri, 24 Apr 2026 13:31:37 +0000
Message-ID: <512622.c4313569388@nixpkgs.nixlore.dev>
In-Reply-To: <512622@nixpkgs.nixlore.dev>
References: <512622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512622#issuecomment-4313569388
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because xcbuild has over 60k dependent packages that I really don't believe are correct (part of them just need the plutil/plistbuddy from another package), I'll try to clean that area up a bit. My current idea for testing is to create a fake xcbuild which just exits with an error for every command - if it doesn't get called during the build, it can be removed.
