From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnugrep: move to by-name
Date: Wed, 06 Aug 2025 06:34:27 +0000
Message-ID: <431361.c3157580867@nixpkgs.nixlore.dev>
In-Reply-To: <431361@nixpkgs.nixlore.dev>
References: <431361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431361#issuecomment-3157580867
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [error](https://github.com/NixOS/nixpkgs/actions/runs/16768692029/job/47478931500?pr=431361) is:

```
- pkgs.gnugrep: This attribute is defined using `_internalCallByNamePackageFile`, which is an internal function not intended for manual use.
```

I have never seen that.

Edit: Not flaky, repeats after re-running.
