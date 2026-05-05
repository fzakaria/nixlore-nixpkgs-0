From: "2hexed" <2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/blueman: remove duplicate `ExecStart`
Date: Tue, 05 May 2026 06:42:06 +0000
Message-ID: <516323.c4377042041@nixpkgs.nixlore.dev>
In-Reply-To: <516323@nixpkgs.nixlore.dev>
References: <516323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516323#issuecomment-4377042041
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Right so in my approach I was trying to [...]
> 
> I don't see how that's better than what I've done here, which is to just delete the `ExecStart` override entirely. The file from the package does what we want, yes?
> 
> > It would be nice if you could implement this, in case the user wants to enable/disable the applet
> 
> I believe that with this PR as it currently is, people get that option.

Ah yes my bad I didn't look at the changes, I'm yet to test this PR but yes this is what I was trying to do, thanks for this :)
