From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xonsh: clean up disabled tests
Date: Tue, 24 Mar 2026 15:42:06 +0000
Message-ID: <499853.rc2982538085@nixpkgs.nixlore.dev>
In-Reply-To: <499853.rc2982006959@nixpkgs.nixlore.dev>
References: <499853@nixpkgs.nixlore.dev> <499853.rc2982006959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499853#discussion_r2982538085
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xo/xonsh/unwrapped.nix b/pkgs/by-name/xo/xonsh/unwrapped.nix
> @@ -19,6 +20,9 @@
>    pytestCheckHook,
>    requests,

The arguments are grouped by where they're used, I guess 🤔
