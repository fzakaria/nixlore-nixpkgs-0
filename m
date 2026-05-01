From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slskd: nodejs_20 EOL -> nodejs_24
Date: Fri, 01 May 2026 20:47:50 +0000
Message-ID: <515341.c4361569432@nixpkgs.nixlore.dev>
In-Reply-To: <515341@nixpkgs.nixlore.dev>
References: <515341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515341#issuecomment-4361569432
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is, but I've always been told it is better to pin versions in packages? I'd like to better grasp the use of pinned version then :)

I'd only pin a version if it will break without a specific pinned version(because we would rather as many packages as possible use the latest version of dependencies for security and maintainability reasons), has this package broken with non-pinned nodeJS versions before?
