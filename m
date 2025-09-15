From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xwayland-satellite: init
Date: Mon, 15 Sep 2025 05:01:27 +0000
Message-ID: <440765.c3290495999@nixpkgs.nixlore.dev>
In-Reply-To: <440765@nixpkgs.nixlore.dev>
References: <440765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440765#issuecomment-3290495999
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only session you're realistically going to be using xwayland-satellite in is niri.

If that is indeed the case, this PR is redundant, now that Niri starts xwayland-satellite on its own.
