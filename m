From: "Trivaris" <Trivaris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add millennium package
Date: Sun, 08 Feb 2026 16:38:40 +0000
Message-ID: <487045.c3867518164@nixpkgs.nixlore.dev>
In-Reply-To: <487045@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045#issuecomment-3867518164
X-GitHub-Login: Trivaris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just cleaned up the diff a bit and fixed up the `steam-millennium` package.
`curlWithGnuTls` sadly didn't work, it produced the same error for some reason.
Also now the path of the millennium library is baked into the bootstrap library so no environmental variables are needed anymore in `steam-millennium`
