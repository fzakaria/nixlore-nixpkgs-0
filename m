From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] zed-editor: 0.204.5 -> 0.207.4
Date: Sat, 27 Sep 2025 09:22:10 +0000
Message-ID: <445924.c3341440279@nixpkgs.nixlore.dev>
In-Reply-To: <445924@nixpkgs.nixlore.dev>
References: <445924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445924#issuecomment-3341440279
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @niklaskorz could you test if you can in any way reproduce this failure on your system or CI. And if yes, please edit `fetch-cargo-vendor-util.py` to log the results of the `glob` function. (If you only build `zed-editor.cargoDeps` you will only have to rebuild a few packages e.g cargo itself, so it wont take ages to debug)

I'll try to find some time this weekend, but yes, I can reproduce it reliably on any x86_64-linux machine.
