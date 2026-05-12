From: "papalouf" <papalouf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Anytype : not deploy correctly on NixOS 25.11 (no menu entry, duplicate dock with whatsapp-electron)
Date: Tue, 12 May 2026 20:27:42 +0000
Message-ID: <518769.c4434506545@nixpkgs.nixlore.dev>
In-Reply-To: <518769@nixpkgs.nixlore.dev>
References: <518769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518769#issuecomment-4434506545
X-GitHub-Login: papalouf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @autrimpo 

```
[lepapalouf@Haro-004:~]$ printf '%s/.local/share/applications/:%s:\0' "$HOME" "$XDG_DATA_DIRS" | while IFS=: read -d: -r dir; do find $dir -name anytype.desktop -exec ls -l {} \; ; done
-rw-r--r-- 1 lepapalouf users 371 23 avril 22:14 /home/lepapalouf/.local/share/applications/anytype.desktop
find: ‘/home/lepapalouf/.nix-profile/share’: No such file or directory
find: ‘/nix/profile/share’: No such file or directory
find: ‘/home/lepapalouf/.local/state/nix/profile/share’: No such file or directory
find: ‘/etc/profiles/per-user/lepapalouf/share’: No such file or directory
find: ‘/nix/var/nix/profiles/default/share’: No such file or directory
lrwxrwxrwx 1 root root 94  1 janv.  1970 /run/current-system/sw/share/applications/anytype.desktop -> /nix/store/wjlydgi4v8ga378ccg8qvd1l9a4xvism-anytype-0.54.11/share/applications/anytype.desktop
```
