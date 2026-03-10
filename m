From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.radicle: Update documentation
Date: Tue, 10 Mar 2026 23:19:49 +0000
Message-ID: <498543.c4035081478@nixpkgs.nixlore.dev>
In-Reply-To: <498543@nixpkgs.nixlore.dev>
References: <498543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498543#issuecomment-4035081478
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what do you want more than services.radicle.settings.node.alias?

Scratch that whole thing - Sorry, I've done far too many experiments lately and must have mixed things up. 

> it would be better in another PR indeed

:+1: 

> I'm not sure rad yet provides a machine-friendly (eg. JSON) output

Nope, there's just that cool table (I know because that's one part of the source I've actually read).

These are what I've been using so far: 

```bash
rad follow | grep ' did:key:z' | cut -d' ' -f2 
rad seed   | grep ' rad:z'     | cut -d' ' -f2
```

not the most elegant things ever, but they seem to work.
