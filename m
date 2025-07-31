From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/display-managers: tty1 everywhere
Date: Thu, 31 Jul 2025 09:32:19 +0000
Message-ID: <428972.c3139216060@nixpkgs.nixlore.dev>
In-Reply-To: <428972@nixpkgs.nixlore.dev>
References: <428972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428972#issuecomment-3139216060
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This change seems to have broken my little module to skip asking for the username in tty1.
>
> Can you try with `services.getty.autologinOnce`? (I confirm it's still working after this change)

works fine, however the results of this option are different to what I wanted. This will automatically log me in. I simply wanted to skip the username prompt only, and still ask for the password on tty1.

EDIT: actually the TTY1 even without my small module presents the same behaviour. The boot messages are still displayed on the screen in between my login prompt. This behaviour is different to the behaviour previously. Below is a photo of what it looked like before and after

https://github.com/user-attachments/assets/a20838bf-8d48-4fe3-a6ef-523c3915cf02
https://github.com/user-attachments/assets/bdff5785-73ff-4460-8847-29e5a7a51a53
