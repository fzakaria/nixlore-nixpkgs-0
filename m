From: "wilfredom" <wilfredom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-settings-daemon, gnome-shell: crash on Handsfree Bluetooth connection
Date: Thu, 22 Jan 2026 23:54:09 +0000
Message-ID: <475202.c3787422153@nixpkgs.nixlore.dev>
In-Reply-To: <475202@nixpkgs.nixlore.dev>
References: <475202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475202#issuecomment-3787422153
X-GitHub-Login: wilfredom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue as well (Gnome session crashing). Happened when joining Google Meet while BT headset is connected. 

From the logs, I got these errors:
```
Gvc:ERROR:../gnome-shell/subprojects/gvc/gvc-mixer-stream.c:535:gvc_mixer_stream_get_port: code should not be reached

gvc_mixer_stream_get_port: assertion 'stream->priv->ports != NULL' failed
```
