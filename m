From: "lunar-seal" <lunar-seal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sable-desktop: init at 1.21
Date: Sat, 22 Aug 2026 14:50:23 +0000
Message-ID: <548099.c5381000259@nixpkgs.nixlore.dev>
In-Reply-To: <548099@nixpkgs.nixlore.dev>
References: <548099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548099#issuecomment-5381000259
X-GitHub-Login: lunar-seal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks okay to me, built on aarch64-linux and seems to work fine in principle. The only thing I noticed is, it does not run natively under Wayland and thus appears blurry with fractional scaling. This would be great to get fixed.
> 
> It would also be nice to get darwin support as well in a follow up PR, but doesn't have to block this one from getting merged IMO.

Sable by default only runs on X11, because the default is to use CEF (Chromium Embedded Framework). Using webkitgtk they would get wayland support, but also loose calls. (You can use webkitgtk by selecting wry as the runtime now though)
There is hope though, as webkitgtk is planning to add webrtc by march 2027. Or CEF working on wayland, whatever happens first.

I do not have regular access to a mac, I tried to build it once, but couldn't get swift to compile something for the notifications plugin. I would appreciate someone following up with darwin support though.
