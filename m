From: "Uzlkav" <Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysboard: init at 9.9.9-unstable-2025-10-23
Date: Sat, 11 Apr 2026 04:33:08 +0000
Message-ID: <505159.c4228185767@nixpkgs.nixlore.dev>
In-Reply-To: <505159@nixpkgs.nixlore.dev>
References: <505159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505159#issuecomment-4228185767
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ItsLiyua Ok, so it does look to be an icon thing. Adwaita (as I am using and I assume you probably are to), just doesn't have `keyboard-shift-symbolic` and `keyboard-enter` icons. [Qogir](https://github.com/vinceliuice/Qogir-theme/) [does](https://github.com/vinceliuice/Qogir-theme/blob/master/src/gnome-shell/icons/scalable/status/keyboard-shift-symbolic.svg), but I don't think I can change icon theme for just this application.

The text workaround does work, though you have to comment/remove the `background-image` property. You can also specify a custom image by putting it in the `.config/sys64/board/` dir:
```css
#sysboard .key-Enter label {
    background-image: url(keyboard-enter.svg);
}
```
