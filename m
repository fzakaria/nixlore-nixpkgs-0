From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gpu-screen-recorder{,-gtk,-notification,-ui}: modernize
Date: Mon, 02 Nov 2026 07:33:47 +0000
Message-ID: <580322.c6571651539@nixpkgs.nixlore.dev>
In-Reply-To: <580322@nixpkgs.nixlore.dev>
References: <580322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580322#issuecomment-6571651539
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> GPU Screen Recorder therefore prefers to be built with `-Dffmpeg_static=true` which comes with a patch to use new nvenc sdk api while supporting old nvidia gpus (down to the first generation nvidia nvenc gpus, which nv-codec-headers 12.1 that nix uses doesn't support either), so it supports old nvidia gpus and also the latest features on newer nvidia gpus. Unfortunately it seems like ffmpeg devs are not interested in such a patch. The flatpak version and AppImage version of gpu screen recorder is built with this option.

maybe its worth compiling ffmpeg with that custom patch for this, like how programs like handbrake vendor custom versions of ffmpeg with patches within nix?
