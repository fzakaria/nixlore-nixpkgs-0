From: "rebmit" <rebmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinny{-unwrapped,-desktop}: 4.12.2 -> 4.12.3
Date: Tue, 23 Jun 2026 15:39:33 +0000
Message-ID: <534269.rc3460997870@nixpkgs.nixlore.dev>
In-Reply-To: <534269.patch.97344aef12c9@nixpkgs.nixlore.dev>
References: <534269@nixpkgs.nixlore.dev> <534269.patch.97344aef12c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534269#discussion_r3460997870
X-GitHub-Login: rebmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/cinny-desktop/package.nix b/pkgs/by-name/ci/cinny-desktop/package.nix

It seems the previous way to disable the updater was incorrect; the correct option should be `.plugins.updater`.

With [the fix](https://github.com/cinnyapp/cinny-desktop/pull/584) introduced in v4.12.3, an update dialog now pops up every time I open `cinny-desktop`.
