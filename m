From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vectorcode: 0.7.7 -> 0.7.14
Date: Thu, 28 Aug 2025 09:01:09 +0000
Message-ID: <436054.c3232603150@nixpkgs.nixlore.dev>
In-Reply-To: <436054@nixpkgs.nixlore.dev>
References: <436054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436054#issuecomment-3232603150
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't remember needing `wheel` in any other packages, why here?

Me neither, but without relaxing it I get:
```
Checking runtime dependencies for vectorcode-0.7.14-py3-none-any.whl
  - wheel<0.46.0 not satisfied by version 0.46.1
```
Now, you are right about the fact that it is useless to explicitly add it to `dependencies`. The "relaxing" is enough.
