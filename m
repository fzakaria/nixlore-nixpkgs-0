From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] afew: 3.0.1 -> 4.0.1
Date: Mon, 20 Jul 2026 20:00:24 +0000
Message-ID: <541691.c5026681182@nixpkgs.nixlore.dev>
In-Reply-To: <541691@nixpkgs.nixlore.dev>
References: <541691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541691#issuecomment-5026681182
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/afewmail/afew/pull/381 seems to fix the `afew.version` problem.

EDIT: <strike>But only if I used `src = /my/path/to/afew/repo`. Building from `src = fetch...` still fails :-( Adding `env.SETUPTOOLS_SCM_PRETEND_VERSION = finalAttrs.version;` doesn't seem to help.</strike>

EDIT2: I messed up. The PR seems sufficient.
