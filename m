From: "VeilSilence" <VeilSilence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cuda_compat: failed to build after nixpkgs update
Date: Fri, 07 Nov 2025 19:40:42 +0000
Message-ID: <458799.c3504556466@nixpkgs.nixlore.dev>
In-Reply-To: <458799@nixpkgs.nixlore.dev>
References: <458799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458799#issuecomment-3504556466
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`allowUnsupportedSystem = true;`
I used it few times, removed packages that relly on it, and forgot about its existence. I thought without explicit `hostPlatform arg`, I would never have an issue, until 3 days ago I decided to update my nixpkgs.
 That's why `meta.is.available` boolean was  always `true`.
Here it goes 3 whole days.
