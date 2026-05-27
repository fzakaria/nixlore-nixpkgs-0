From: "kalishxern" <kalishxern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scx_full: scx_lavd and scx_bpfland fail to load BPF program on Linux 7.0.10
Date: Wed, 27 May 2026 14:07:41 +0000
Message-ID: <523534.c4555273778@nixpkgs.nixlore.dev>
In-Reply-To: <523534@nixpkgs.nixlore.dev>
References: <523534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523534#issuecomment-4555273778
X-GitHub-Login: kalishxern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Error: Failed to load BPF program
> > May 24 16:18:06 nixos bash[26013]: Caused by:
> > May 24 16:18:06 nixos bash[26013]:     Invalid argument (os error 22)
> 
> Hi could you share your SCX configuration?

Yeah happy to do that

```
services.scx={enable=true;scheduler="scx_lavd";extraArgs=["--performance"];};
```

for bpfland I was wrong thinking it have performance, so I just back to not have extraArgs
