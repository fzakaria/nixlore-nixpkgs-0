From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.localthings: init at 0.20.0
Date: Sat, 08 Aug 2026 12:34:07 +0000
Message-ID: <550463.c5226121765@nixpkgs.nixlore.dev>
In-Reply-To: <550463@nixpkgs.nixlore.dev>
References: <550463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550463#issuecomment-5226121765
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like it's trying to do something that won't work out of the box for our systemd service of home-assistant:

```
DEBUG (SyncWorker_8) [custom_components.localthings.config_flow] port 49155 failed: Cannot allocate write+execute memory for ffi.callback(). You might be running on a system that prevents this. For more information, see https://cffi.readthedocs.io/en/latest/using.html#callbacks
```
