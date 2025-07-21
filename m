From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmware-workstation: 17.6.3 -> 17.6.4
Date: Mon, 21 Jul 2025 23:01:10 +0000
Message-ID: <427242.c3099774614@nixpkgs.nixlore.dev>
In-Reply-To: <427242@nixpkgs.nixlore.dev>
References: <427242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427242#issuecomment-3099774614
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[vmmon.diff.txt](https://github.com/user-attachments/files/21355147/vmmon.diff.txt)
[vmnet.diff.txt](https://github.com/user-attachments/files/21355148/vmnet.diff.txt)

Further investigation with diffoscope reveals that only the timestamps have changed within the .tar files, that's all.

So I think I can concretely say, there's no changes at all to the kernel modules, wherever the vulnerability was, it's not in the kernel modules.

The security advisory does mention VM escape, but doesn't necessarily make mention of escaping _into ring 0_.

I tested a Windows 11 installation with this version and everything seems to have gone well, guest is running smoothly.
