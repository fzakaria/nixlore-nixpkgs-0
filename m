From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockpit: 352 -> 353.1
Date: Mon, 22 Dec 2025 03:18:28 +0000
Message-ID: <470507.r3602474530@nixpkgs.nixlore.dev>
In-Reply-To: <470507@nixpkgs.nixlore.dev>
References: <470507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470507#pullrequestreview-3602474530
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Flakey test, first time failed on my machine with curl timeout, second time failed with selenium "could not scroll element into view" while trying to click the login button, third time passed. Will try to address it in a follow-up PR (e.g. by changing curl to `wait_until_succeeds`, not sure how to tackle the selenium error yet).

Reviewed-by: andre4ik3 <andre4ik3@users.noreply.github.com>
