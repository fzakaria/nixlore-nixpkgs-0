From: "toimine" <toimine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: many apps fail on a new Wine prefix as it can no longer initialise OpenGL
Date: Mon, 26 Oct 2026 10:14:56 +0000
Message-ID: <578819.c6413537653@nixpkgs.nixlore.dev>
In-Reply-To: <578819@nixpkgs.nixlore.dev>
References: <578819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578819#issuecomment-6413537653
X-GitHub-Login: toimine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was a Mesa bug, I had just downgraded and both issues were fixed. 26.2.3 was the last good version, while 26.2.4 causes the same crashes.
I’m still keeping up the issue though, because I didn’t pinpoint the bad commit. I’ll rename the issue now
