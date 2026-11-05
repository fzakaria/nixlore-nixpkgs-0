From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchurl should try another mirror after a hash mismatch
Date: Thu, 05 Nov 2026 21:35:34 +0000
Message-ID: <583546.c6670157601@nixpkgs.nixlore.dev>
In-Reply-To: <583546@nixpkgs.nixlore.dev>
References: <583546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583546#issuecomment-6670157601
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are already protected against malicious mirrors via FOD hash. As for retrying urls, that is probably possible. Single file hashes are the same thing as what coreutils sha256sum returns. It just can only happen in FODs with recursiveHash is false, and there is no postFetch that can mess with it.
