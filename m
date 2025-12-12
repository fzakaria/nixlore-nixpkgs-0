From: "Amronos" <Amronos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ament-cmake-core-jazzy: init at 2.5.4-1
Date: Fri, 12 Dec 2025 11:11:06 +0000
Message-ID: <435794.c3646043407@nixpkgs.nixlore.dev>
In-Reply-To: <435794@nixpkgs.nixlore.dev>
References: <435794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435794#issuecomment-3646043407
X-GitHub-Login: Amronos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Generally nixpkgs has been moving away from package sets. There's a good case to be made either way, but I think distributing the latest version of everything probably makes more sense in context.

By latest version do you mean per ROS distro latest version or the rolling versions? ~If we aren't going with package sets, I think we should at least distribute the packages with names like ros-jazzy-ament-cmake-core, as that is the name used on Ubuntu.~ EDIT: seems stupid in hindsight as everything would need to go in the ``ro/`` directory.
