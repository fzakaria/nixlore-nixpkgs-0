From: "poperigby" <poperigby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sun, 09 Nov 2025 23:58:16 +0000
Message-ID: <446307.c3508967122@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3508967122
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anything I can do to help here? These options seem much more reasonable than the current ones.

I'd also like to mention I'm getting this error when trying to run it:

```
Error machine login for Haddock : ent: machine not found
127.0.0.1 - [Sun, 09 Nov 2025 15:55:06 PST] \"POST /v1/watchers/login HTTP/1.1 401 345.943µs \"crowdsec/v1.7.2-linux\" \"
attempt 1 out of 2
Error machine login for Haddock : ent: machine not found 
127.0.0.1 - [Sun, 09 Nov 2025 15:55:06 PST] \"POST /v1/watchers/login HTTP/1.1 401 123.611µs \"crowdsec/v1.7.2-linux\" \"
attempt 2 out of 2
Error machine login for Haddock : ent: machine not found
127.0.0.1 - [Sun, 09 Nov 2025 15:55:06 PST] \"POST /v1/watchers/login HTTP/1.1 401 100.691µs \"crowdsec/v1.7.2-linux\" \"
max attempts reached for status code 401
crowdsec init: while initializing LAPIClient: authenticate watcher (Haddock): API error: ent: machine not found
```

This is my current configuration: https://gist.github.com/poperigby/63ef3e5b6205b6a5e4de320bcb63838a
