From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghidra: 12.0.2 -> 12.0.4
Date: Mon, 30 Mar 2026 09:34:41 +0000
Message-ID: <502853.c4153604159@nixpkgs.nixlore.dev>
In-Reply-To: <502853@nixpkgs.nixlore.dev>
References: <502853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502853#issuecomment-4153604159
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This needs a manual backport.

Am I correct in my understanding that this would be a backport of that singular security-relevant patch or patch series then? The release branches are on Ghidra 11 or earlier, we _cannot_ backport 12.x as a whole. And what to do about `ghidra-bin`?
