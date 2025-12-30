From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lato
Date: Tue, 30 Dec 2025 01:59:57 +0000
Message-ID: <473007.c3698043930@nixpkgs.nixlore.dev>
In-Reply-To: <473007@nixpkgs.nixlore.dev>
References: <473007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473007#issuecomment-3698043930
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you able to access the link? I still get a 404:

```
❯ wget https://www.latofonts.com/download/Lato2OFL.zip
--2025-12-29 20:59:16--  https://www.latofonts.com/download/Lato2OFL.zip
Resolving www.latofonts.com (www.latofonts.com)... 65.181.113.55
Connecting to www.latofonts.com (www.latofonts.com)|65.181.113.55|:443... connected.
HTTP request sent, awaiting response... 404 Not Found
2025-12-29 20:59:17 ERROR 404: Not Found.
```

If the source is missing, I don't think anyone can build it. Would that not qualify as a build failure?
