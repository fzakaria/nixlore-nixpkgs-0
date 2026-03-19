From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graylog: tracking issue
Date: Thu, 19 Mar 2026 06:43:19 +0000
Message-ID: <499333.c4088153675@nixpkgs.nixlore.dev>
In-Reply-To: <499333@nixpkgs.nixlore.dev>
References: <499333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499333#issuecomment-4088153675
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > > 26.05: should we also keep the 6.3?
> > > > > I vote against it. Let's keep nixpkgs clean
> > > 
> > > 
> > > so we need another voice(s) ((-; I kept using the 6.3 until the 7.0.2 (or so). after one or two "fix" releases and testing in lab I moved all my production to 7.0.x.
> > 
> > 
> > Question, is 6.3 EOL or deprecated?
> 
> see the [supported versions](https://go2docs.graylog.org/current/setting_up_graylog/supported_versions.htm).
> 
> `End of Release Support marks the date when Graylog ceases providing standard code release support, such as bug fixes and security patches, for that version. `
> 
> 6.3 will be supported up to June 30, 2026.

I would say keep until `26.11` which will be unstable once 26.11 is released as stable which is sometime may.
The geninue policy is remove once it becomes EOL, because of security issues. Please see https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package for more info. ~~I would look into a meta.problems marking it for removal in 26.05. I am happy to do a pr for this if you want?~~ I have made a pr that should warn people if they use 6.1 here: #501237 and they can mark it as an error, what ever they wish.
