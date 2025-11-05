From: "andreashgk" <andreashgk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ungoogled-chromium: 142.0.7444.59-1 fails to launch
Date: Wed, 05 Nov 2025 15:42:35 +0000
Message-ID: <458848.c3491970720@nixpkgs.nixlore.dev>
In-Reply-To: <458848@nixpkgs.nixlore.dev>
References: <458848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458848#issuecomment-3491970720
X-GitHub-Login: andreashgk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, this does not change things. I did notice that the last two lines I provided in my output don't appear 100% of the time:
```
❯ chromium --disable-gpu
[4174:4174:0100/000000.243515:ERROR:media/gpu/vaapi/vaapi_wrapper.cc:1631] vaInitialize failed: unknown libva error
zsh: trace trap (core dumped)  chromium --disable-gpu
❯ chromium
[4339:4339:0100/000000.265252:ERROR:media/gpu/vaapi/vaapi_wrapper.cc:1631] vaInitialize failed: unknown libva error
zsh: trace trap (core dumped)  chromium
❯ time chromium --disable-gpu
[5181:5181:0100/000000.996582:ERROR:media/gpu/vaapi/vaapi_wrapper.cc:1631] vaInitialize failed: unknown libva error
zsh: trace trap (core dumped)  chromium --disable-gpu
chromium --disable-gpu  0.14s user 0.14s system 1% cpu 21.715 total
[3:3:0100/000000.433129:ERROR:content/zygote/zygote_linux.cc:633] Zygote could not fork: process_type renderer numfds 5 child_pid -1
[3:3:0100/000000.433495:ERROR:content/zygote/zygote_linux.cc:665] write: Broken pipe (32)
```
I ran ungoogled-chromium in this case
