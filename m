From: "cronyakatsuki" <cronyakatsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [kernel] 6.17.3: using kernel 6.17.3 makes my system gradually slowdown/freeze over time
Date: Sun, 26 Oct 2025 17:36:47 +0000
Message-ID: <455594.c3448721082@nixpkgs.nixlore.dev>
In-Reply-To: <455594@nixpkgs.nixlore.dev>
References: <455594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455594#issuecomment-3448721082
X-GitHub-Login: cronyakatsuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Journalctl logs of last boot with the freezing/slowdown happening: http://0x0.st/K2IJ.txt

CC @K900 

I'm not sure anymore that's it's really a kernel issue but more with how derivations started applying or my ssd is dying ( Which would suprise me as the system isn't even a month old and smart doesn't report any errors unless the older drives in my system are somehow causing this )

EDIT: Forgot to add, the issue start happening after I opened wezterm terminal from inside foot terminal, and then it started being reproducible using `nh os switch/test` on applying derivations, about half an hour before this I was trying to get wake on lan to work on my system which is why I was suspecting my bios settings and reseted them.
