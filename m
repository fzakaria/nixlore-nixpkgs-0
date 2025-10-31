From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtkclient: init at 2.0.1-unstable-2025-09-26
Date: Fri, 31 Oct 2025 22:02:01 +0000
Message-ID: <432318.c3475018741@nixpkgs.nixlore.dev>
In-Reply-To: <432318@nixpkgs.nixlore.dev>
References: <432318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432318#issuecomment-3475018741
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Added the proper `sourceProvenance` definitions in the latest push and dropped the udev rules files in the push before that.

Nice!

 
> Continuing a remaining point of discussion from #447819 here:
> 
> > maybe we should keep the udev rules until this version of systemd has been in unstable, 25.05, and the upcoming 25.11 for a few weeks?
> 
> Any branch that doesn't have the new systemd version still has `android-udev-rules` available, which is a more updated version of the `50-android.rules` in `mtkclient`.

Sounds like a good plan, thanks for looking into this.

I'm going to go ahead and approve this PR as its looking good!
