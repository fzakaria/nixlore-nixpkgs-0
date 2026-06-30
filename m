From: "AdrielVelazquez" <AdrielVelazquez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antigravity-cli: 1.0.8 -> 1.0.12
Date: Tue, 30 Jun 2026 11:23:47 +0000
Message-ID: <532344.c4842835779@nixpkgs.nixlore.dev>
In-Reply-To: <532344@nixpkgs.nixlore.dev>
References: <532344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532344#issuecomment-4842835779
X-GitHub-Login: AdrielVelazquez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@u3kkasha It's because of the additional items after the version. 

We should probably do something like this 

```
  version = "1.0.14"; 
  buildId = "6049473256882176"; 
  wholeVersion = "${version}-${buildId}";
```
