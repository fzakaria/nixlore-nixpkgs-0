From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] engelsystem: 3.7.0 -> 3.7.1
Date: Fri, 02 Oct 2026 14:08:10 +0000
Message-ID: <569211.r5392779960@nixpkgs.nixlore.dev>
In-Reply-To: <569211@nixpkgs.nixlore.dev>
References: <569211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569211#pullrequestreview-5392779960
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Fails `nixosTests.engelsystem`, log excerpt:
```
vm-test-run-engelsystem> engelsystem: must succeed: curl engelsystem/login -sS -f -b cookie -F 'login=admin' -F 'password=asdfasdf' -F '_token=<token' -L | xmllint -html -xmlout - >news
vm-test-run-engelsystem> engelsystem # curl: (22) The requested URL returned error: 419
```
