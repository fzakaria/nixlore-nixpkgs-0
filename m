From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.Coro: fix build with gcc15
Date: Tue, 09 Dec 2025 09:46:08 +0000
Message-ID: <469243.c3631298029@nixpkgs.nixlore.dev>
In-Reply-To: <469243@nixpkgs.nixlore.dev>
References: <469243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469243#issuecomment-3631298029
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something is wrong with actions:
https://github.com/NixOS/nixpkgs/actions/runs/20058425550/job/57529098324?pr=469243
https://github.com/NixOS/nixpkgs/actions/runs/20058425550/job/57529098322?pr=469243
```
warning: error: unable to download 'https://nixpkgs-gha.cachix.org/fgxnxjvsvac2sanabpar3xpfl70sph04.narinfo': HTTP error 500

       response body:

       Something went wrong; retrying in 344 ms
warning: error: unable to download 'https://nixpkgs-gha.cachix.org/q8vqrr11n4215miwjqymxq2wxnir6al1.narinfo': HTTP error 500

       response body:

       Something went wrong; retrying in 258 ms
Error: The operation was canceled.
```
