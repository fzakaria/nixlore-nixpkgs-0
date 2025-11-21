From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchnextcloudapp: allow convenient filtering in allowNonSourcePredicate
Date: Fri, 21 Nov 2025 13:54:19 +0000
Message-ID: <463347.r3492862497@nixpkgs.nixlore.dev>
In-Reply-To: <463347@nixpkgs.nixlore.dev>
References: <463347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463347#pullrequestreview-3492862497
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can't you work around this with `parseDrvName`?

The problem is now that `pname` is

```
      "pname": "nextcloud-app-notify_push-1.2.1",
```

whereas

```
      "name": "notify_push-v1.2.1.tar.gz",
```

I think it's not only pretty awkward that pname isn't a prefix of name, I'm also not sure if this would break implicit assumptions somewhere.
