From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kreuzberg: init at 4.0.0rc21
Date: Wed, 08 Jul 2026 12:18:48 +0000
Message-ID: <481041.c4914691894@nixpkgs.nixlore.dev>
In-Reply-To: <481041@nixpkgs.nixlore.dev>
References: <481041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481041#issuecomment-4914691894
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the package tries to download some library:
```
  thread 'main' (9403) panicked at crates/kreuzberg-tesseract/build.rs:572:17:
  Failed to download leptonica after 5 attempts: error sending request for url (https://codeload.github.com/DanBloomberg/leptonica/zip/refs/tags/1.86.0)	  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace	warning: build failed, waiting for other jobs to finish...	
```
