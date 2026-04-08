From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packcc: 3.0.0 -> 3.1.0
Date: Wed, 08 Apr 2026 04:13:40 +0000
Message-ID: <501604.c4203784465@nixpkgs.nixlore.dev>
In-Reply-To: <501604@nixpkgs.nixlore.dev>
References: <501604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501604#issuecomment-4203784465
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good questions. I can see that they have tests running for macos in gha, but idr if that implies they are holding it differently, or if gha has a gcc in the macos runners.

I can test a macos fix locally to confirm it. 

Disabling the tests is probably acceptable if patching around it (or holding it differently) turns into a quagmire.
