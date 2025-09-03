From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quartus-prime-lite: Questa fails to launch on x86_64-linux
Date: Wed, 03 Sep 2025 17:00:22 +0000
Message-ID: <439664.c3250046545@nixpkgs.nixlore.dev>
In-Reply-To: <439664@nixpkgs.nixlore.dev>
References: <439664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439664#issuecomment-3250046545
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Update: I got it to run by finding the unwrapped executable and running it with `steam-run`.
> 
> ```
> LM_LICENSE_FILE=/path/to/license steam-run /nix/store/818mnmqnb8sphl9z1nsrcgmwmgy38f18-quartus-prime-lite-unwrapped-23.1std.1.993/questa_fse/bin/vsim
> ```

Good! Then we are much closer to a fix :-)
