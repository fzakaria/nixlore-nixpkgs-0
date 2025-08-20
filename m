From: "jcstryker" <jcstryker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-console: crash when exiting kgx application + other gtk apps
Date: Wed, 20 Aug 2025 03:37:06 +0000
Message-ID: <434889.c3204071593@nixpkgs.nixlore.dev>
In-Reply-To: <434889@nixpkgs.nixlore.dev>
References: <434889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434889#issuecomment-3204071593
X-GitHub-Login: jcstryker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DerRockWolf - yes I do have an NVIDIA - not surprised that is relevant

```
  environment.variables = {
    GSK_RENDERER = "ngl";
  };
```

looks like this did not resolve the issue for me
