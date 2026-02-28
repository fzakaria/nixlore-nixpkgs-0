From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xrt: init at 2.21.75; fastflowlm: init at 0.9.34
Date: Sat, 28 Feb 2026 17:58:47 +0000
Message-ID: <494907.c3977504255@nixpkgs.nixlore.dev>
In-Reply-To: <494907@nixpkgs.nixlore.dev>
References: <494907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494907#issuecomment-3977504255
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads up: amdxdna kernel module is not compatible with the firmware (major 7, minor 2 and onward) in latest kernel. This breaks loading the module so `/dev/accel/accel0` will not be visible.

Tracking issue: https://gitlab.freedesktop.org/drm/amd/-/issues/5009
