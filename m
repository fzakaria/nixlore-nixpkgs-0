From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-c: 0.10.19 -> 0.10.22
Date: Thu, 28 May 2026 17:16:30 +0000
Message-ID: <524167.c4566529274@nixpkgs.nixlore.dev>
In-Reply-To: <524167@nixpkgs.nixlore.dev>
References: <524167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524167#issuecomment-4566529274
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure that it's relevant, but I'm having trouble trying to build cargo-c on staging. It seems I'm having trouble fetching the source. I've retried it (only 2 times so far, so I'll try it a few more times later), but it still might be notable for people. Do I need some api key or something? 

```
structuredAttrs is enabled

trying https://crates.io/api/v1/crates/cargo-c/0.10.22+cargo-0.96.0/download
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed
  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 403
Warning: Problem (retrying all errors). Retrying in 1 second. 3 retries left.
  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 403
Warning: Problem (retrying all errors). Retrying in 2 seconds. 2 retries left.
  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 403
Warning: Problem (retrying all errors). Retrying in 4 seconds. 1 retry left.
  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 403
error: cannot download cargo-c-0.10.22+cargo-0.96.0.tar.gz from any mirror
```
