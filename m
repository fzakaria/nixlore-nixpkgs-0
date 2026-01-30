From: "vicgeentor" <vicgeentor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_7-full: fix build failure on ffmpeg version 7.1.1
Date: Fri, 30 Jan 2026 15:11:59 +0000
Message-ID: <485356.c3824248329@nixpkgs.nixlore.dev>
In-Reply-To: <485356@nixpkgs.nixlore.dev>
References: <485356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485356#issuecomment-3824248329
X-GitHub-Login: vicgeentor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might fix https://github.com/NixOS/nixpkgs/issues/483540 if the kdenlive package is changed to be built with ffmpeg_7-full instead of its default ffmpeg-full which currently points to ffmpeg version 8.01.
