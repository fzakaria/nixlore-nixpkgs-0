From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chez: unconditional runtime crash on Darwin architectures
Date: Mon, 13 Oct 2025 02:18:35 +0000
Message-ID: <451203.c3395655740@nixpkgs.nixlore.dev>
In-Reply-To: <451203@nixpkgs.nixlore.dev>
References: <451203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451203#issuecomment-3395655740
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it reads the version here:
https://github.com/cisco/ChezScheme/blob/fdf6b3f5d069bf53082bb827f46714f2de8f11f5/c/scheme.c#L648-L681

Where it first checks the file's magic number, then the version
