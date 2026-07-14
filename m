From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tetro-tui: init at 3.6.1
Date: Tue, 14 Jul 2026 20:37:52 +0000
Message-ID: <541695.r4698243002@nixpkgs.nixlore.dev>
In-Reply-To: <541695@nixpkgs.nixlore.dev>
References: <541695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541695#pullrequestreview-4698243002
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few more suggestions:

- Consider adding a working [`passthru.updateScript`](https://github.com/NixOS/nixpkgs/blob/6fadb09232f2c60e39cee074970543b32539fbbe/pkgs/README.md#automatic-package-updates)
- Consider running [`versionCheckHook`](https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook) as a smoke test
