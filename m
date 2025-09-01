From: "sigmike" <sigmike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: monado: segfault on startup
Date: Mon, 01 Sep 2025 12:45:38 +0000
Message-ID: <439075.c3242228957@nixpkgs.nixlore.dev>
In-Reply-To: <439075@nixpkgs.nixlore.dev>
References: <439075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439075#issuecomment-3242228957
X-GitHub-Login: sigmike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have a crash at startup with a different error (`File already exists in database`) and on 25.05. I mention it here because it is also related to protobuf and opencv, so it may be a similar problem. Here's the startup log: https://textbin.net/raw/fapdviiqax.

I've disabled opencv by adding `-DBUILD_WITH_OPENCV=OFF` and this error is gone.
