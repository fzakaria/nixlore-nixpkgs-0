From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prefetch-npm-deps: support file: scheme for dependencies
Date: Fri, 06 Mar 2026 01:20:31 +0000
Message-ID: <484423.c4008872055@nixpkgs.nixlore.dev>
In-Reply-To: <484423@nixpkgs.nixlore.dev>
References: <484423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484423#issuecomment-4008872055
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonhoo I ended up refactoring this and no longer touch `fixup_lockfile`. Perhaps that issue should be handled in a separate PR?
