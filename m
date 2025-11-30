From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lutris: doesn't work with umu-launcher
Date: Sun, 30 Nov 2025 19:35:42 +0000
Message-ID: <465252.c3593189830@nixpkgs.nixlore.dev>
In-Reply-To: <465252@nixpkgs.nixlore.dev>
References: <465252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465252#issuecomment-3593189830
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked a bit into this issue (since I regularly use Lutris and umu) and looks like the symbolic links issue can be observed when also running a game with no evident effect on the running application. Until now, I haven't seen or looked into this because  it hasn't influenced any program installation or execution I've done so far.

That being said, it would be interesting to see if the setup application that the OP is executing might cause the 'shm_unlink: No such file or directory' error... Also, it would be interesting to see if this linkage issue is something we are doing due to our unreasonable number of symbolic links or just something that happens with umu no matter the target system.

https://github.com/user-attachments/assets/00b06429-90c0-46ba-b03d-7911dddb43d5

EDIT: On a related note, can the OP try to execute this setup installation using the Lutris flatpak application (preferably with wine version (GE/Proton/etc.) to see if it's working as expected?
