From: "gradientvera" <gradientvera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/crowdsec: old notification config files aren't removed
Date: Wed, 05 Nov 2025 07:22:28 +0000
Message-ID: <458206.c3489714638@nixpkgs.nixlore.dev>
In-Reply-To: <458206@nixpkgs.nixlore.dev>
References: <458206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458206#issuecomment-3489714638
X-GitHub-Login: gradientvera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, today I ran into this:
```
> cscli postoverflows list
WARNING multiple parsers named myips/whitelist: ignoring /etc/crowdsec/parsers/s02-enrich/bvdy8ik58vidh09afwakh241mwilvy20-parsers-s02-enrich.yaml 
```
And after investigating I found an old copy of a parser under `/etc/crowdsec/parsers/s02-enrich/`
