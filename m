From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kopia: 0.22.0 -> 0.22.2
Date: Wed, 26 Nov 2025 16:32:38 +0000
Message-ID: <465038.c3582159171@nixpkgs.nixlore.dev>
In-Reply-To: <465038@nixpkgs.nixlore.dev>
References: <465038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465038#issuecomment-3582159171
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa thanks for catching this!

These are used when mounting a WebDAV repo with:
```shell
kopia mount --webdav all mountpoint
```
Without `--webdav`, kopia defaults to FUSE, so the error doesn't trigger.
