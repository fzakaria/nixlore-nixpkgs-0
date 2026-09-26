From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curlMinimal: add httpsigSupport
Date: Sat, 26 Sep 2026 17:45:52 +0000
Message-ID: <563728.r5326780923@nixpkgs.nixlore.dev>
In-Reply-To: <563728@nixpkgs.nixlore.dev>
References: <563728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563728#pullrequestreview-5326780923
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building `curlMinimal.override { httpsigSupport = true; }` yields

```
...
configure: WARNING: unrecognized options: --with-httpsig
...
```
