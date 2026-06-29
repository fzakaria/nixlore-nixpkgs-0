From: "unkn" <unkn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: orca-slicer: Crashes and No preview
Date: Mon, 29 Jun 2026 13:07:54 +0000
Message-ID: <513195.c4832940582@nixpkgs.nixlore.dev>
In-Reply-To: <513195@nixpkgs.nixlore.dev>
References: <513195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513195#issuecomment-4832940582
X-GitHub-Login: unkn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi,
> 
> Normally that is fixed in : [#534163](https://github.com/NixOS/nixpkgs/pull/534163) But can you also confirm is your case ?

This works for me (nvidia + wayland), but with X11 backend:
`[warning] Wayland detected but wxWidgets has no EGL support (wxHAS_EGL is OFF). Forcing X11 backend.`

>  If anyone can also try this : [#536314](https://github.com/NixOS/nixpkgs/pull/536314)

I've tried it, it does work and uses wayland, but the video stream no longer works. This is not because of this patch though (I got it working by patching orca-slicer), but it is a side effect so wanted to mention:
`Native Wayland liveview requires the GStreamer GTK video sink. Please install the gtksink plugin for GStreamer, then restart OrcaSlicer.`
