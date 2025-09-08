From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: fix rust-gdb, rust-gdbgui and rust-lldb on cross compilers
Date: Mon, 08 Sep 2025 18:57:50 +0000
Message-ID: <440482.c3267532331@nixpkgs.nixlore.dev>
In-Reply-To: <440482@nixpkgs.nixlore.dev>
References: <440482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440482#issuecomment-3267532331
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure, I was very confused at first why `rust-gdb` wasn't there only to find out it's because the cross compiler doesn't link it. I think I would be fine with either option.
