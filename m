From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beets: 2.3.1 -> 2.4.0
Date: Fri, 03 Oct 2025 20:40:41 +0000
Message-ID: <444095.c3367158116@nixpkgs.nixlore.dev>
In-Reply-To: <444095@nixpkgs.nixlore.dev>
References: <444095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444095#issuecomment-3367158116
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The tests are passing locally for me but hydra is not happy: https://hydra.nixos.org/build/307683966/nixlog/1

They all have the same failure message: `RuntimeError: image cannot be obtained without artresizer backend`

Smells like a sandbox interaction. Maybe disable them?

UPDATE: Doesn't appear to be the sandbox. Disabled affected tests in #448344
