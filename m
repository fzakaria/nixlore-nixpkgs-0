From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI: silent eval failures in staging for all architectures
Date: Sat, 31 Jan 2026 21:02:39 +0000
Message-ID: <485598.c3829322361@nixpkgs.nixlore.dev>
In-Reply-To: <485598@nixpkgs.nixlore.dev>
References: <485598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485598#issuecomment-3829322361
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, looks like in those failures `attrpaths-superset.json.drv` is being built for all targets (not just locally evalled one).
