From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: graphical corruption on unstable
Date: Thu, 30 Jul 2026 22:14:00 +0000
Message-ID: <547568.c5136812262@nixpkgs.nixlore.dev>
In-Reply-To: <547568@nixpkgs.nixlore.dev>
References: <547568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547568#issuecomment-5136812262
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on 153.0.1 (on amdgpu) with no visible graphics corruption.

You are most likely looking at an issue with your rendering/compositing pipeline, that the wayland codepath triggers, but the X11 one does not.

Can you try the non-open driver instead?
