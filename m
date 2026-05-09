From: "Plamper" <Plamper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/plasma6: Auto rotate screen does not work
Date: Sat, 09 May 2026 22:27:39 +0000
Message-ID: <518448.c4413850921@nixpkgs.nixlore.dev>
In-Reply-To: <518448@nixpkgs.nixlore.dev>
References: <518448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518448#issuecomment-4413850921
X-GitHub-Login: Plamper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My kwin somehow seems not owned by my session

```
gdbus call --system \
        --dest org.freedesktop.login1 \
        --object-path /org/freedesktop/login1 \
        --method org.freedesktop.login1.Manager.GetSessionByPID \
        "$(pgrep kwin_wayland | head -1)"
Error: GDBus.Error:org.freedesktop.login1.NoSessionForPID: PID 2685 does not belong to any known session
```
