From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sable-desktop: init at 1.21
Date: Sat, 22 Aug 2026 16:20:50 +0000
Message-ID: <548099.r5000558113@nixpkgs.nixlore.dev>
In-Reply-To: <548099@nixpkgs.nixlore.dev>
References: <548099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548099#pullrequestreview-5000558113
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> Sable by default only runs on X11, because the default is to use CEF (Chromium Embedded Framework). Using webkitgtk they would get wayland support, but also loose calls. (You can use webkitgtk by selecting wry as the runtime now though) There is hope though, as webkitgtk is planning to add webrtc by march 2027. Or CEF working on wayland, whatever happens first.

I see, okay then.

> I do not have regular access to a mac, I tried to build it once, but couldn't get swift to compile something for the notifications plugin. I would appreciate someone following up with darwin support though.

I do have a mac, maybe I can take a shot at it some time.

Reviewed-by: fugidev <fugidev@users.noreply.github.com>
