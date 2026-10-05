From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prefetch-yarn-deps: use undici and EnvHttpProxyAgent to support proxies
Date: Mon, 05 Oct 2026 14:10:31 +0000
Message-ID: <567156.c5996195741@nixpkgs.nixlore.dev>
In-Reply-To: <567156@nixpkgs.nixlore.dev>
References: <567156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567156#issuecomment-5996195741
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR. I currently see the following warning:

```
[DEP0169] DeprecationWarning: `url.parse()` behavior is not standardized and prone to errors that have security implications. Use the WHATWG URL API instead. CVEs are not issued for `url.parse()` vulnerabilities.
```
