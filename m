From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: settings with typed options
Date: Sat, 06 Jun 2026 13:59:13 +0000
Message-ID: <469020.r4432682520@nixpkgs.nixlore.dev>
In-Reply-To: <469020@nixpkgs.nixlore.dev>
References: <469020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469020#pullrequestreview-4432682520
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> However I didn't set the config attribute inside the submodule because, while trying to build the nix manual, those values where being accessed and they depend on NixOS' config leading to an impure build.

Makes sense, I missed that issue.

Diff looks good, just have a few suggestions for things to change.
