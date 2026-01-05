From: "flyingpeakock" <flyingpeakock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbit-manage: init at 4.6.5
Date: Mon, 05 Jan 2026 11:23:49 +0000
Message-ID: <466747.rc2661170067@nixpkgs.nixlore.dev>
In-Reply-To: <466747.rc2661019478@nixpkgs.nixlore.dev>
References: <466747@nixpkgs.nixlore.dev> <466747.rc2661019478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466747#discussion_r2661170067
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qb/qbit_manage/package.nix b/pkgs/by-name/qb/qbit_manage/package.nix

I had to add `dontCheckRuntimeDeps = true` to get it to build since upstream pins dependency versions. I tried `pythonRelaxDeps` first but it wasn't working for ruamel-yaml and bencodepy is called bencode-py in nix so that was also failing.
