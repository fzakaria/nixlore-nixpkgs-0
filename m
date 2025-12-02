From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlc: 3.0.21 -> 3.0.22
Date: Tue, 02 Dec 2025 16:17:25 +0000
Message-ID: <444671.c3602870463@nixpkgs.nixlore.dev>
In-Reply-To: <444671@nixpkgs.nixlore.dev>
References: <444671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444671#issuecomment-3602870463
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Got these when trying to drag progress bar, it works but outputs these in terminal:
> 
> ```
> [00007fadc4c08dd0] main decoder error: Timestamp conversion failed for 5400001: no reference clock
> [00007fadc4c08dd0] main decoder error: Could not convert timestamp 0 for FFmpeg
> [h264 @ 0x7fadc4c2e180] get_buffer() failed
> [h264 @ 0x7fadc4c2e180] thread_get_buffer() failed
> [h264 @ 0x7fadc4c2e180] decode_slice_header error
> [h264 @ 0x7fadc4c2e180] no frame!
> ```
> 
> The `get_buffer()` failed is also seen in current version, `main decoder error` is new

I can reproduce both errors with both 3.0.21 and 3.0.22, although they don't appear every time.
