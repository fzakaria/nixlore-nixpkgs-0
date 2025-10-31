From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] importNpmLock: fix handling of git url
Date: Fri, 31 Oct 2025 02:58:51 +0000
Message-ID: <456663.c3471113090@nixpkgs.nixlore.dev>
In-Reply-To: <456663@nixpkgs.nixlore.dev>
References: <456663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456663#issuecomment-3471113090
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what the `allowed-uris` settings is, but it's failing to fetch the git+ssh url in restricted eval mode. The error also has an extra `git+` prefix which makes it look wrong, but it seems to be a bug in nix itself (I opened https://github.com/NixOS/nix/issues/14429)
