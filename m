From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sage
Date: Fri, 24 Jul 2026 12:01:40 +0000
Message-ID: <545171.c5069621246@nixpkgs.nixlore.dev>
In-Reply-To: <545171@nixpkgs.nixlore.dev>
References: <545171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545171#issuecomment-5069621246
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the analysis! I'm tempted to just add `dontCheckPythonMetadata = true;`, since I think of sagelib more as "Sage minus wrappers" than as "a Python library that can be freely imported". But maybe renaming sagelib to sagemath everywhere is fine too. @7c6f434c @timokau Any preferences?
