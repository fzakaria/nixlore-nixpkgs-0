From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distroshelf: 1.0.15 -> 1.3.0
Date: Sun, 07 Dec 2025 14:28:02 +0000
Message-ID: <468565.c3622221022@nixpkgs.nixlore.dev>
In-Reply-To: <468565@nixpkgs.nixlore.dev>
References: <468565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468565#issuecomment-3622221022
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[pid 289825] execve("/bin/distrobox", ["distrobox", "enter", "archlinux"], 0x559b75c0d180 /* 106 vars */) = -1 ENOENT (No such file or directory)
[pid 289825] execve("/usr/bin/distrobox", ["distrobox", "enter", "archlinux"], 0x559b75c0d180 /* 106 vars */) = -1 ENOENT (No such file or directory)
```

The built-in terminal simply doesn't work
