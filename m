From: "ranidspace" <ranidspace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ryubing: general refactor and fixes
Date: Mon, 08 Jun 2026 19:53:20 +0000
Message-ID: <527708.c4652894527@nixpkgs.nixlore.dev>
In-Reply-To: <527708@nixpkgs.nixlore.dev>
References: <527708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527708#issuecomment-4652894527
X-GitHub-Login: ranidspace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may not fail to start, it may only call ffmpeg if it's used to render a video inside of a game. I think if we don't want to add any expensive checks, someone likely may have to check it manually every time
