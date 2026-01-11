From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscad-unstable: fix version number
Date: Sun, 11 Jan 2026 23:54:19 +0000
Message-ID: <478887.c3736418369@nixpkgs.nixlore.dev>
In-Reply-To: <478887@nixpkgs.nixlore.dev>
References: <478887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478887#issuecomment-3736418369
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, separately, we need to replace with `.` as in your later proposal so that the version array is a three-part array not just [2025].

Maybe split out the date and use it both in the `version` and in `OPENSCAD_VERSION` though, because `substring 17` looks like a pain
