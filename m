From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nova-filters: fix src and remove homepage
Date: Fri, 25 Sep 2026 07:58:59 +0000
Message-ID: <566582.c5828993000@nixpkgs.nixlore.dev>
In-Reply-To: <566582@nixpkgs.nixlore.dev>
References: <566582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566582#issuecomment-5828993000
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: Ah, I now see what you mean by anubis.
How can we fix this?



**Old message:**

After feeding nix the new hash, it turns out that the tarball seems to be corrupted:
```
nova-filters> unpacking source archive /nix/store/ns7591r3f0978rkm3pm9cx34nhbp0p6x-nova-filters_0.2-2.tar.gz
nova-filters>
nova-filters> gzip: stdin: not in gzip format
nova-filters> tar: Child returned status 1
nova-filters> tar: Error is not recoverable: exiting now
nova-filters> do not know how to unpack source archive /nix/store/ns7591r3f0978rkm3pm9cx34nhbp0p6x-nova-filters_0.2-2.tar.gz
```

When I download manually, I do get a working tarball.
Every time I re-try downloading with nix, I get a different hash, but the same failure: ``not in gzip format``.
