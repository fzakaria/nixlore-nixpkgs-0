From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micropython: 1.25.0 -> 1.26.0
Date: Sun, 10 Aug 2025 22:18:40 +0000
Message-ID: <432573.c3172930351@nixpkgs.nixlore.dev>
In-Reply-To: <432573@nixpkgs.nixlore.dev>
References: <432573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432573#issuecomment-3172930351
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building on aarch64-darwin and this test failed for me too:

```
FAIL  thread/stress_schedule.py
```

maybe let's skip it as well?
