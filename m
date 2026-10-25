From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.nspawn-interactive: use standard wait timeouts
Date: Sun, 25 Oct 2026 17:23:58 +0000
Message-ID: <578540.c6400770770@nixpkgs.nixlore.dev>
In-Reply-To: <578540@nixpkgs.nixlore.dev>
References: <578540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578540#issuecomment-6400770770
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 Can you please confirm if you see this failure all the time, on any builder, or only sporadically? And is there anything special about the builder you use that could e.g. make the test run slow, or the kernel to deny some syscalls, or anything else worth knowing? I can't seem to make it fail like this, unless I explicitly disable autologin, so any clues would be valuable.
