From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: gate command execution for `installShellCompletion` behind `buildPlatform.canExecute hostPlatform`
Date: Fri, 12 Sep 2025 12:27:55 +0000
Message-ID: <442353.c3285096100@nixpkgs.nixlore.dev>
In-Reply-To: <442353@nixpkgs.nixlore.dev>
References: <442353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442353#issuecomment-3285096100
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The single rebuild is shiori, due what i assume was a simple logic error in https://github.com/NixOS/nixpkgs/pull/307123/commits/3ac2687c48671f8ed0288c71afa299be9f246f86
