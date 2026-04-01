From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/76] home-assistant: 2026.3.4 -> 2026.4.0
Date: Wed, 01 Apr 2026 15:55:29 +0000
Message-ID: <504899.c4171070261@nixpkgs.nixlore.dev>
In-Reply-To: <504899@nixpkgs.nixlore.dev>
References: <504899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504899#issuecomment-4171070261
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS test currently fails with
```
ERROR (MainThread) [homeassistant.setup] Setup failed for 'conversation': Unable to import component: No module named 'hassil'
```
and other similar errors. I wonder if the default_config component is now active by default even though we don't use it in the test.
