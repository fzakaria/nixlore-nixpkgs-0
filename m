From: "mariovagomarzal" <mariovagomarzal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.plastexshowmore: 0.1.0 -> 0.0.2
Date: Thu, 19 Mar 2026 19:13:53 +0000
Message-ID: <496096.c4092681146@nixpkgs.nixlore.dev>
In-Reply-To: <496096@nixpkgs.nixlore.dev>
References: <496096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496096#issuecomment-4092681146
X-GitHub-Login: mariovagomarzal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I'm encountering a build failure with leanblueprint 0.0.20 (updated in #473725) due to a plastexshowmore version mismatch. The error is:

```                                                                                                                                          
  Checking runtime dependencies for leanblueprint-0.0.20-py3-none-any.whl
    - plastexshowmore>=0.0.2 not satisfied by version 0.0.1
```

Would this PR fix that issue? It seems like updating plastexshowmore to 0.0.2 would satisfy the dependency, but I wanted to confirm since I don't understand why it says "0.1.0 -> 0.0.2" instead of "0.0.1 -> 0.0.2".
