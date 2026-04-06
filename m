From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.20.21 -> 9.20.22
Date: Mon, 06 Apr 2026 16:26:27 +0000
Message-ID: <506842.c4193464473@nixpkgs.nixlore.dev>
In-Reply-To: <506842@nixpkgs.nixlore.dev>
References: <506842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506842#issuecomment-4193464473
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bind.tests.withCheck fails some time tests :facepalm: 

```
bind> [  ERROR   ] --- "1970-01-01T00:00:00" != "1969-12-31T16:00:00"
bind> [   LINE   ] --- time_test.c:284: error: Failure!
bind> [  FAILED  ] isc_time_formatISO8601L_test
bind> [ RUN      ] isc_time_formatISO8601Lms_test
bind> [  ERROR   ] --- "1970-01-01T00:00:00.000" != "1969-12-31T16:00:00.000"
bind> [   LINE   ] --- time_test.c:318: error: Failure!
bind> [  FAILED  ] isc_time_formatISO8601Lms_test
bind> [ RUN      ] isc_time_formatISO8601Lus_test
bind> [  ERROR   ] --- "1970-01-01T00:00:00.000000" != "1969-12-31T16:00:00.000000"
bind> [   LINE   ] --- time_test.c:352: error: Failure!
bind> [  FAILED  ] isc_time_formatISO8601Lus_test
```

already on master, so not a blocker
