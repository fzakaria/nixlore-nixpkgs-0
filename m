From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Anytype : not deploy correctly on NixOS 25.11 (no menu entry, duplicate dock with whatsapp-electron)
Date: Thu, 05 Nov 2026 13:27:33 +0000
Message-ID: <518769.c6659190018@nixpkgs.nixlore.dev>
In-Reply-To: <518769@nixpkgs.nixlore.dev>
References: <518769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518769#issuecomment-6659190018
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, everyone. This should already be resolved. If you still have these old desktop files, manual removal and a reboot (or a relog into the desktop environment) should fix it, and the broken desktop entries should no longer appear afterwards. Without manual removal, the following files will exist indefinitely and remain broken.

```sh
rm ~/.local/share/applications/anytype.desktop ~/.local/share/applications/anytype-xwayland.desktop
```

I will close the issue after a while if there are no reports of this not working; if it persists, we can reopen it.
