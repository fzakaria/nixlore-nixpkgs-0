From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/authelia: use lib.types.externalPath
Date: Sat, 25 Jul 2026 21:42:49 +0000
Message-ID: <538576.r4780256961@nixpkgs.nixlore.dev>
In-Reply-To: <538576@nixpkgs.nixlore.dev>
References: <538576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538576#pullrequestreview-4780256961
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> Constrain the authelia secrets.*File and settings.log.file_path options to lib.types.externalPath, which only accepts absolute non-store path strings. Passing an unquoted path literal (which silently copies its contents into the Nix store) now fails at evaluation time with a clear type error instead of being accepted.

IMHO, this is valuable info that should go into the git commit message.

(Maybe it's just me, but I find it odd every time I see a detailed PR messages instead of git commit message, seeing as the latter is what's persistent / what matters / what gets copied to the PR anyway.)

Reviewed-by: bjornfor <bjornfor@users.noreply.github.com>
