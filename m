From: "lromor" <lromor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librealsense: add missing support to udev rules
Date: Thu, 08 Jan 2026 10:02:29 +0000
Message-ID: <477438.c3723119027@nixpkgs.nixlore.dev>
In-Reply-To: <477438@nixpkgs.nixlore.dev>
References: <477438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477438#issuecomment-3723119027
X-GitHub-Login: lromor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Out of curiosity, do you have hardware to test `rs-enum.sh` (it says "mipi devices on Jetson and IPU6")? For example, I see that it uses `which`, but you don't have it in the wrapper arguments.

Good point, no, some stuff was written as "best effort" but I couldn't test all these features and devices. I should also add `which`.
