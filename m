From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] subminer: init at 0.19.6
Date: Tue, 21 Jul 2026 14:40:59 +0000
Message-ID: <544228.rc3623093612@nixpkgs.nixlore.dev>
In-Reply-To: <544228@nixpkgs.nixlore.dev>
References: <544228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544228#discussion_r3623093612
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/subminer/subminer.desktop b/pkgs/by-name/su/subminer/subminer.desktop

You shouldnt create this manually, see [this](https://nixos.org/manual/nixpkgs/stable/#trivial-builder-makeDesktopItem) instead.
