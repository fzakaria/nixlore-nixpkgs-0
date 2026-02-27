From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firebase-tools: note: candidate expects 1 argument, 4 provided
Date: Fri, 27 Feb 2026 04:58:55 +0000
Message-ID: <478586.c3970794901@nixpkgs.nixlore.dev>
In-Reply-To: <478586@nixpkgs.nixlore.dev>
References: <478586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478586#issuecomment-3970794901
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What can we do as next steps here? Happy to help but unsure how.

I've sent the bug upstream and they have someone assigned to fix it. It takes more than overriding one dependency (there's core code in firebase-tools that assumes the older re2) so we're stuck waiting.
