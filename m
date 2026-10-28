From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdarr: 2.87.01 -> 3.06.00
Date: Wed, 28 Oct 2026 05:30:44 +0000
Message-ID: <572724.c6461472863@nixpkgs.nixlore.dev>
In-Reply-To: <572724@nixpkgs.nixlore.dev>
References: <572724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572724#issuecomment-6461472863
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using the latest patchelf there was a bug where the bundled node would get mangled and tdarr nodes couldnt process files anymore

this should fix it by just bundling the nixpkgs `nodejs`

It wants `nodejs_24`, but I'm using `nodejs` to avoid bundling two seperate runtimes
