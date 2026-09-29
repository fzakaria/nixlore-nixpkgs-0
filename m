From: "MegaManSec" <MegaManSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gixy: 0.1.21 -> 0.13.0; RFC: switch to maintained fork
Date: Tue, 29 Sep 2026 21:19:41 +0000
Message-ID: <471466.c5899136668@nixpkgs.nixlore.dev>
In-Reply-To: <471466@nixpkgs.nixlore.dev>
References: <471466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471466#issuecomment-5899136668
X-GitHub-Login: MegaManSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could lower the default_server_flag check to low instead of medium (seems reasonable, I suppose), but I think missing_worker_processes should be medium, unless there's some reason not to keep it there. It's difficult to decide that severities, it's all just totally arbitrary.
