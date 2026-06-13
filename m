From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.idea: dialogs do not display properly
Date: Sat, 13 Jun 2026 11:06:42 +0000
Message-ID: <531200.c4698340311@nixpkgs.nixlore.dev>
In-Reply-To: <531200@nixpkgs.nixlore.dev>
References: <531200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531200#issuecomment-4698340311
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you find our if your window manager switched from X11 to Wayland in this update? If you're using wayland you might want to try adding

```
File: /home/leona/.config/JetBrains/IntelliJIdea2026.1/idea64.vmoptions
-Dawt.toolkit.name=WLToolkit
```

That switches IntelliJ to use their 'new' wayland rendering instead of via XWayland. For me this works quite well
