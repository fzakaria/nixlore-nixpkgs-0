From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ament-cmake-core-jazzy: init at 2.5.4-1
Date: Thu, 11 Dec 2025 03:23:19 +0000
Message-ID: <435794.c3639898566@nixpkgs.nixlore.dev>
In-Reply-To: <435794@nixpkgs.nixlore.dev>
References: <435794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435794#issuecomment-3639898566
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are we sure that we want to proceed with ROS packaging in this way? Wouldn't it be better to have something like rosJazzyPackages.ament-cmake-core, similar to how Python packages are structured?

Generally nixpkgs has been moving away from package sets. There's a good case to be made either way, but I think distributing the latest version of everything _probably_ makes more sense in context.
