From: "vicgeentor" <vicgeentor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: fix failing dependency (ffmpeg)
Date: Fri, 30 Jan 2026 00:16:48 +0000
Message-ID: <485120.c3821072868@nixpkgs.nixlore.dev>
In-Reply-To: <485120@nixpkgs.nixlore.dev>
References: <485120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485120#issuecomment-3821072868
X-GitHub-Login: vicgeentor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could we apply it directly to the ffmpeg package?

I think this is the best way, yes. If you look at the package definition of ffmpeg they do a lot of patching based on the version. That approach would be perfect here. I can do that tomorrow and make a different PR. The affected packages that use ffmpeg_7-full might need to change their ffmpeg version override hash. I'll take a look at that as well, if nobody has done it by the time I can work on this.
