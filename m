From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cosmic-greeter: startup failure with "NoWaylandLib"
Date: Thu, 27 Nov 2025 08:49:57 +0000
Message-ID: <464940.c3584781481@nixpkgs.nixlore.dev>
In-Reply-To: <464940@nixpkgs.nixlore.dev>
References: <464940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464940#issuecomment-3584781481
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, you're right, https://github.com/NixOS/nixpkgs/issues/464392#issuecomment-3576419665 looks like the same root cause, sorry for the duplicate :(

(in my defense that comment wasn't there yet when I filed this, and "cosmic-greeter doesn't link to libwayland" versus "cosmic-comp can't load libEGL" didn't quite look like the same issue)
