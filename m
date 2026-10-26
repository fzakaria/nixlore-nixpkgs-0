From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS fails to boot
Date: Mon, 26 Oct 2026 04:42:28 +0000
Message-ID: <578910.c6408405746@nixpkgs.nixlore.dev>
In-Reply-To: <578910@nixpkgs.nixlore.dev>
References: <578910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578910#issuecomment-6408405746
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had these in my config
```
kernelParams = [
 "module.sig_enforce=1"
 "lockdown=confidentiality"
];
```

Removing these fixed it. But not sure what changed from `26.11.20261015.fe13242` to `26.11.20261020.02c087f` because it was working with these enabled before.
