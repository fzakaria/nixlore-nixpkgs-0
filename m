From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LibreChat Affected by Arbitrary File Write via `execute_code` Artifact Filename Traversal
Date: Mon, 27 Apr 2026 15:09:44 +0000
Message-ID: <507883.c4328121533@nixpkgs.nixlore.dev>
In-Reply-To: <507883@nixpkgs.nixlore.dev>
References: <507883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507883#issuecomment-4328121533
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The affected code paths (which lack the filename sanitizer) also exist in 0.8.0, so I believe it's affected after all
