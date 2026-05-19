From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] truenas-incus-ctl: init at 0.7.7
Date: Tue, 19 May 2026 18:45:29 +0000
Message-ID: <522004.c4490949441@nixpkgs.nixlore.dev>
In-Reply-To: <522004@nixpkgs.nixlore.dev>
References: <522004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522004#issuecomment-4490949441
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The lint is failing now because the package.nix doesn't have a newline at EOF, I don't know when that happened.

Also a couple of nits:

Should have a newline between these
```
  __structuredAttrs = true;
  meta = {
```

And this really is a nit, but the pr title should match the init commit message (technically it can be arbitrary, but this is convention)
