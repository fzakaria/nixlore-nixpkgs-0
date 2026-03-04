From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.batinfo: 2.0 -> 0.4.2
Date: Wed, 04 Mar 2026 00:56:59 +0000
Message-ID: <495358.c3994540352@nixpkgs.nixlore.dev>
In-Reply-To: <495358@nixpkgs.nixlore.dev>
References: <495358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495358#issuecomment-3994540352
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And yes, the upstream project really released version 2.0 _before_ version 0.4.2, I believe it's a typo and should have been version 0.2 actually:

We need to set `passthru.skipBulkUpdate = true` in order to avoid commits like d246e946ce821f48d0dc65fe5fa9de428c98fc7f.
