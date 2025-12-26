From: "JuggerbAUT" <JuggerbAUT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ddclient NixOS module generates incorrect service unit, referencing old system generations
Date: Fri, 26 Dec 2025 23:36:56 +0000
Message-ID: <472547.c3693479551@nixpkgs.nixlore.dev>
In-Reply-To: <472547@nixpkgs.nixlore.dev>
References: <472547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472547#issuecomment-3693479551
X-GitHub-Login: JuggerbAUT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's odd. I had a look in the NixOS module and didn't spot anything that could cause such behaviour.


Ok weird, I fixed it for my machine by deleting the pckg manually and rebuild my config. But maybe take a look at it again if someone else runs into same the issue.
