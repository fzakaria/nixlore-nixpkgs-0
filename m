From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisper-cpp: add optional FFmpeg support
Date: Wed, 26 Nov 2025 16:26:54 +0000
Message-ID: <463682.c3582137809@nixpkgs.nixlore.dev>
In-Reply-To: <463682@nixpkgs.nixlore.dev>
References: <463682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463682#issuecomment-3582137809
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Aleksanaa @hughobrien @aviallon @jsierles thank you so much for your thorough reviews !
> 
> So as mentioned above, because I have my own spin of `llama-swap` package and module, I cannot easily check if the format conversion goes well with the official one as it is, or if, as in my case, it needs to be explicitly allowed to write in `/tmp`. At least that's how I solved this error:
> 
> ```
> [in#0 @ 0x56457df2f040] Error opening input: No such file or directory
> Error opening input file whisper-server-20251121-014036-459268320.wav.
> Error opening input files: No such file or directory
> ```
> 
> If (and only if) it's quick and easy for any of you, may I kindly ask you to do the check and ping me back with the outcome ? (keep in mind to run `whisper-server` with the `--convert` flag)
> 
> If not then I'll migrate my config to the official llama-swap and check it myself, but it will take a bit of time. It's no problem though, I don't mean to be abusing of your limited time.
> 
> Thanks again !

Well, here is an even better idea: add a simple check that verifies the proper working of whisper-cpp with a format that requires conversion.
