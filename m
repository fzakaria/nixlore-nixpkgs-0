From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: gate command execution for `installShellCompletion` behind `buildPlatform.canExecute hostPlatform`
Date: Fri, 12 Sep 2025 12:25:26 +0000
Message-ID: <442353.c3285088964@nixpkgs.nixlore.dev>
In-Reply-To: <442353@nixpkgs.nixlore.dev>
References: <442353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442353#issuecomment-3285088964
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build shiori shiori.passthru.tests
