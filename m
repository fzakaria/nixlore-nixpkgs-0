From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leo-editor: 6.8.8 -> 6.8.10
Date: Sun, 16 Aug 2026 20:54:43 +0000
Message-ID: <527587.c5309622362@nixpkgs.nixlore.dev>
In-Reply-To: <527587@nixpkgs.nixlore.dev>
References: <527587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527587#issuecomment-5309622362
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> leo qt.multimedia.symbolsresolver: Couldn't load pipewire-0.3 library qt.multimedia.symbolsresolver: Couldn't resolve pipewire-0.3 symbols setting leoID from os.getenv('USER'): 'mypc' read only: /nix/store/fz9hz0kskwqy5dcgyqr65fx8vv45wf9c-leo-editor-6.8.8/share/leo-editor/leo/config/leoSettings.leo Leo 6.8.8, April 14, 2026 Python 3.13.13, PyQt version 6.11.0 linux SessionManager.load_snapshot: no previous session qt.qpa.wayland.textinput: virtual void QtWaylandClient::QWaylandTextInputv3::zwp_text_input_v3_leave(wl_surface*) Got leave event for surface 0x0 with focusing surface 0x633178b344a0
> 
> (python3.13:168008): GLib-GIO-ERROR **: 15:45:44.617: Settings schema 'org.gtk.Settings.FileChooser' is not installed Aborted (core dumped) leo

Works on my machine though? Does this happen to you with version 6.8.8?
