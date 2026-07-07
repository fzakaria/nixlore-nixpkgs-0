From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steel{,-language-server}: stop setting default `STEEL_HOME`
Date: Tue, 07 Jul 2026 17:25:52 +0000
Message-ID: <539326.c4906558539@nixpkgs.nixlore.dev>
In-Reply-To: <539326@nixpkgs.nixlore.dev>
References: <539326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539326#issuecomment-4906558539
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know this is not ideal, but removing it will not make it any better. The package by default would be incomplete and require manual work to make it complete. Currently it is complete and requires manual work only to have repl history (AFAIK).

I've been meaning to do something upstream about it, but I didn't have the time to do it yet
