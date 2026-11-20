From: "yueyinqiu" <yueyinqiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] never-idle: init at 0.2.4
Date: Fri, 20 Nov 2026 13:51:30 +0000
Message-ID: <590786.c7041229226@nixpkgs.nixlore.dev>
In-Reply-To: <590786@nixpkgs.nixlore.dev>
References: <590786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590786#issuecomment-7041229226
X-GitHub-Login: yueyinqiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My agent suggested that this is a cgo issue — gopsutil's cgo path fails to build on macOS. Upstream also builds with `CGO_ENABLED=0`. I've added it now.

Linux works fine with this change, but I wasn't able to test a darwin build.
