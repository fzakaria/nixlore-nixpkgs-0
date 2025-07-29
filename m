From: "wirew0rm" <wirew0rm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: picoscope: Unsupported device
Date: Tue, 29 Jul 2025 08:15:37 +0000
Message-ID: <429209.c3131212810@nixpkgs.nixlore.dev>
In-Reply-To: <429209@nixpkgs.nixlore.dev>
References: <429209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429209#issuecomment-3131212810
X-GitHub-Login: wirew0rm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've never managed to get any of the scopes I have available to work with the nixpkgs version of picoscope 7. Same error as shown above. I assumed that there is some local configuration problem on my systems and it works for others, since the package gets updated regularly. I participated in the initial packaging and testing the old picoscope 6 version, but I have to admit, that whenever I have to use the picoscope app, I use a local overlay with the picoscope 6 derivation (which still works for me to this day).
I've done some poking at the logs and strace output, but wasn't able to find anything useful (it seems to correctly locate and dlopen the drivers for the different devices). The drivers for the individual devices work when using them via the C interface, which is what I mostly use.

I would be interested to hear from anyone who has successfully run picoscope 7 with actual hardware what their setup is and maybe compare configuration and logs.

I've also successfully packaged picoscope7 for yocto, where it works without problems.
