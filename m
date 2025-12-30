From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: certificate-ripper
Date: Tue, 30 Dec 2025 16:38:26 +0000
Message-ID: <475225.c3699897127@nixpkgs.nixlore.dev>
In-Reply-To: <475225@nixpkgs.nixlore.dev>
References: <475225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475225#issuecomment-3699897127
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh that's it! I'm using both 8444 and 8443. I had figured that the sandbox would handle isolating ports used by tests from the outside world, but seems like that isn't the case. Thank you and sorry for the noise!
