From: "xNefas" <xNefas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quantframe: 1.5.9 -> 1.6.12
Date: Sun, 01 Feb 2026 04:01:05 +0000
Message-ID: <484972.c3830323949@nixpkgs.nixlore.dev>
In-Reply-To: <484972@nixpkgs.nixlore.dev>
References: <484972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484972#issuecomment-3830323949
X-GitHub-Login: xNefas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> 
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
> 
> Command: `nixpkgs-review pr 484972` Commit: `2f9dfa1d756e8be9e6f0ea1a26e11fca692765aa`
> ### `x86_64-linux`
> ✅ 1 package built:

Getting these error lines when trying to play the audio that should be played when receiving a notification, which also freezes the application.
```
GStreamer element appsink not found. Please install it.
GStreamer element autoaudiosink not found. Please install it

(WebKitWebProcess:1937649): GLib-GObject-CRITICAL **: 04:40:26.071: invalid (NULL) pointer instance

(WebKitWebProcess:1937649): GLib-GObject-CRITICAL **: 04:40:26.071: g_signal_connect_data: assertion 'G_TYPE_CHECK_INSTANCE (instance)' failed
```

The most relevant issues and context I could find to this is [this issue on Tauri](https://github.com/tauri-apps/tauri/issues/4642).

Installing gst_all_1.gst-plugins-base, gst_all_1.gst-plugins-good and gst_all_1.gstreamer did not solve the issue, although I believe there's more context in [this reply](https://github.com/OpenTaiko/OpenTaiko-Hub/issues/4#issuecomment-3415356709) to an issue in OpenTaiko-Hub
