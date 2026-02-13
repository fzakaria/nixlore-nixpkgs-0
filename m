From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: calibre has a Path Traversal Leading to Arbitrary File Corruption and Code Execution
Date: Fri, 13 Feb 2026 09:36:32 +0000
Message-ID: <488052.c3896027911@nixpkgs.nixlore.dev>
In-Reply-To: <488052@nixpkgs.nixlore.dev>
References: <488052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488052#issuecomment-3896027911
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Stebalien why must the fix be backported? Wouldn't it be possible to just replace the python3Packages inputs with python314Packages? Is there some convention that means we stick with python 3.13 until we bump the entire nixpkgs?
