From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librealsense: add missing support to udev rules
Date: Thu, 08 Jan 2026 09:55:00 +0000
Message-ID: <477438.r3638580978@nixpkgs.nixlore.dev>
In-Reply-To: <477438@nixpkgs.nixlore.dev>
References: <477438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477438#pullrequestreview-3638580978
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Out of curiosity, do you have hardware to test `rs-enum.sh` (it says "mipi devices on Jetson and IPU6")? For example, I see that it uses `which`, but you don't have it in the wrapper arguments.
