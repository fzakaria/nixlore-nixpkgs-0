From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.mypyllant: init at 0.9.9
Date: Sat, 06 Dec 2025 21:12:49 +0000
Message-ID: <467747.rc2595472550@nixpkgs.nixlore.dev>
In-Reply-To: <467747.rc2595312624@nixpkgs.nixlore.dev>
References: <467747@nixpkgs.nixlore.dev> <467747.rc2595312624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467747#discussion_r2595472550
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/country-list/default.nix b/pkgs/development/python-modules/country-list/default.nix

Unfortunately, the `country-list` package does not have any tests. Adding `pytestCheckHook` therefore fails (complaining that there are no tests).

I added `pytestImportsCheck` though.
