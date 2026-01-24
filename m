From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pre-commit: fail to build dotnet
Date: Sat, 24 Jan 2026 20:53:58 +0000
Message-ID: <450554.c3795499698@nixpkgs.nixlore.dev>
In-Reply-To: <450554@nixpkgs.nixlore.dev>
References: <450554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450554#issuecomment-3795499698
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duplicate of #462451. 
The dependency chain is `pre-commit → dotnet-sdk (nativeCheckInputs) → swift-5.10.1`.
