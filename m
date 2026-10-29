From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gpu-screen-recorder{,-gtk,-notification,-ui}: modernize
Date: Thu, 29 Oct 2026 10:44:35 +0000
Message-ID: <580322.c6494551448@nixpkgs.nixlore.dev>
In-Reply-To: <580322@nixpkgs.nixlore.dev>
References: <580322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580322#issuecomment-6494551448
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on Intel Arc Pro B70 (NixOS, Wayland, x86_64-linux) at dbdd49c, with the packages and the module from this PR. `--info` picks the Intel card and lists h264, hevc and av1. Recording a 3440x1440 monitor with `-w DP-4` goes through the gsr-kms-server wrapper without pkexec. The GTK frontend records the Intel monitor too. gsr-ui records through gsr-ui-cli (on the AMD iGPU monitor). Without LD_LIBRARY_PATH libEGL and libGL come from libglvnd and iHD_drv_video.so from /run/opengl-driver/lib.
