From: "nekohasekai" <nekohasekai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sing-geoip, sing-geosite: stop packaging .db files
Date: Wed, 04 Mar 2026 03:59:46 +0000
Message-ID: <495720.c3995108363@nixpkgs.nixlore.dev>
In-Reply-To: <495720@nixpkgs.nixlore.dev>
References: <495720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495720#issuecomment-3995108363
X-GitHub-Login: nekohasekai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > Please simply remove the geodb packages as Alpine's packagers did. Keeping these packages seems to recommend a dependency approach to our users that is not actually recommended (relying on a slow-updating package manager package instead of actually online HTTPS files that are updated on demand via ETAG).
> > > 
> > > 
> > > Some users may not like the idea of downloading random stuffs from the internet, even if they are data files.
> > 
> > 
> > Both sing-geoip and sing-geosite files are published on GitHub. If GitHub is untrusted, what about nixpkgs?
> 
> I'm not saying not trusted, just that you have to download stuff from the internet, e.g. what if you are in an air-gaped environment (probably not a good example, but you get the idea).

I don't understand. If that's the case, then nixpkgs has a reason to package the entire internet. How could an air-gaped environment possibly need sing-boxes and rule-sets?
