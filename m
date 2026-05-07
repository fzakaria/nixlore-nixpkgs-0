From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plover_5: 5.0.0.dev2 -> 5.3.0, fix darwin build
Date: Thu, 07 May 2026 05:32:09 +0000
Message-ID: <514946.c4394371617@nixpkgs.nixlore.dev>
In-Reply-To: <514946@nixpkgs.nixlore.dev>
References: <514946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514946#issuecomment-4394371617
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> evdev.uinput.UInputError: "/dev/uinput" cannot be opened for writing

I can't reproduce this error on NixOS, sway. Maybe some udev rules on your side, dunno.

> If you have access to a macOS environment, could you help check its functionality?

~~It shows up as Disconnected, I'll have to debug later...~~

EDIT: of course as I say that, it magically starts working 😑

https://github.com/user-attachments/assets/db821bf1-4496-467a-b02b-710dcecbbab3

https://github.com/user-attachments/assets/25e8b12c-11f5-47f9-903b-94e16da90f9d
