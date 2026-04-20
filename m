From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: Nix fetcher fetchFromHuggingFace
Date: Mon, 20 Apr 2026 20:51:11 +0000
Message-ID: <506302.c4284197861@nixpkgs.nixlore.dev>
In-Reply-To: <506302@nixpkgs.nixlore.dev>
References: <506302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506302#issuecomment-4284197861
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started on this a few years ago but never completed it.

- [flakes/utils/fetchers/fetchFromHuggingFace.nix at feat/huggingface-model-downloader · fore-stun/flakes](https://github.com/fore-stun/flakes/blob/a8c22c11f4c5daca60aed33fee6db38c578ce19e/utils/fetchers/fetchFromHuggingFace.nix)
- [flakes/utils/fetchers/huggingface-model-downloader.nix at feat/huggingface-model-downloader · fore-stun/flakes](https://github.com/fore-stun/flakes/blob/a8c22c11f4c5daca60aed33fee6db38c578ce19e/utils/fetchers/huggingface-model-downloader.nix)

Feel free to use any code, etc. I think I ended up patching the library I was using. (An alternative to patching would be a sandbox with a proxy… not sure how that would work.)
