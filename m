From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chez: unconditional runtime crash on Darwin architectures
Date: Mon, 13 Oct 2025 02:26:41 +0000
Message-ID: <451203.c3395665094@nixpkgs.nixlore.dev>
In-Reply-To: <451203@nixpkgs.nixlore.dev>
References: <451203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451203#issuecomment-3395665094
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is where it emits the *.boot header
https://github.com/cisco/ChezScheme/blob/fdf6b3f5d069bf53082bb827f46714f2de8f11f5/s/compile.ss#L1833

and also
https://github.com/cisco/ChezScheme/blob/fdf6b3f5d069bf53082bb827f46714f2de8f11f5/s/mkheader.ss#L160
