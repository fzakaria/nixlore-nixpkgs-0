From: "AuricViolet" <AuricViolet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALVR: Errors with 'Failed to create VAAPI encoder'
Date: Tue, 24 Feb 2026 01:37:46 +0000
Message-ID: <469740.c3948372175@nixpkgs.nixlore.dev>
In-Reply-To: <469740@nixpkgs.nixlore.dev>
References: <469740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469740#issuecomment-3948372175
X-GitHub-Login: AuricViolet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

21:30:33.004 INFO Server connected
21:32:38.917 INFO Initial socket buffer size: send: 87040B, recv: 131072B
21:32:38.964 INFO Initial socket buffer size: send: 212992B, recv: 212992B
21:32:38.964 INFO Set socket send buffer succeeded: 8388608
21:32:38.964 INFO Set socket recv buffer succeeded: 8388608
21:32:38.965 INFO Render Target: 4288 2240
21:32:38.965 INFO Refresh Rate: 90
21:32:38.978 INFO Received new playspace with size: [2, 2]
21:32:39.293 INFO CEncoder::Run
21:32:39.293 INFO CEncoder Listening
21:32:39.295 INFO CEncoder client connected, pid 8626, cmdline /home/isolde/.local/share/Steam/steamapps/common/SteamVR/bin/linux64/vrcompositor
21:32:39.325 INFO Using Vulkan device AMD Radeon RX 9070 XT (RADV GFX1201)
21:32:39.327 INFO Using device path /dev/dri/renderD128
21:32:39.328 INFO FrameRender: Input size 4288x2240
21:32:39.330 INFO FrameRender: Output size 2560x1184
21:32:39.349 ERROR Encoder: Setting BufferSourceContext.pix_fmt to a HW format requires hw_frames_ctx to be non-NULL!
21:32:39.351 ERROR Failed to create VAAPI encoder: filter_in creation failed: Invalid argument
Please make sure you have installed VAAPI runtime.
21:32:39.354 INFO x264: using cpu capabilities: MMX2 SSE2Fast SSSE3 SSE4.2 AVX FMA3 BMI2 AVX2 AVX512
21:32:39.355 INFO x264: profile Constrained Baseline, level 5.2, 4:2:0, 8-bit
21:32:39.357 INFO Using SW encoder
21:32:49.999 INFO Server disconnected`

Looks like an encoder issue, ALVR can't see VAAPI ?
