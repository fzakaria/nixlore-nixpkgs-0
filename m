From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Syntax errors with a stricter Nix parser
Date: Wed, 11 Nov 2026 16:02:15 +0000
Message-ID: <586573.c6800696904@nixpkgs.nixlore.dev>
In-Reply-To: <586573@nixpkgs.nixlore.dev>
References: <586573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/586573#issuecomment-6800696904
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These are syntax errors with a stricter Nix parser.

What does this mean. There is no grammar specification, there is a single canonical source of what defines the Nix language: the Nix interpreter. There are other implementations such as Lix that we maintain compatibility with since they are widely used, but they are not a source of truth.
