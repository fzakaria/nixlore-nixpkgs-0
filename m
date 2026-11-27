From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] garage-webadmin: init at v0.2.3
Date: Fri, 27 Nov 2026 02:00:58 +0000
Message-ID: <593395.c7207760180@nixpkgs.nixlore.dev>
In-Reply-To: <593395@nixpkgs.nixlore.dev>
References: <593395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593395#issuecomment-7207760180
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://git.deuxfleurs.fr/Deuxfleurs/garage-webadmin/src/branch/main/package.json#L8-L19

The difference is basically (with some indirection) the flags `--base=/ui/ --mode integrated`.

And the env for integrated is:

```
VITE_API_HOST=/
VITE_FORCE_API_HOST=TRUE
```

So it mostly comes down to the integrated build being setup to be served from /ui/ and you don't get an field to freely choose an API endpoint during login.
