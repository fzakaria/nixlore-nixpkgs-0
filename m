From: "omentic" <omentic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/immich: triggers duplicate login in graphical session
Date: Fri, 31 Oct 2025 06:38:22 +0000
Message-ID: <449255.c3471521888@nixpkgs.nixlore.dev>
In-Reply-To: <449255@nixpkgs.nixlore.dev>
References: <449255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449255#issuecomment-3471521888
X-GitHub-Login: omentic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went back to set up Immich again recently after updating the rest of my system. I triggered the same or a similar database mismatch issue from my building + disabling + rebuilding, but did not encounter the buggy login behavior. I think this may have been a more general issue with how some login process that interfaces with systemd services was interacting with repeatedly crashing services. In any case, I can no longer reproduce this and I suspect it's gone for good, so I'm closing.
