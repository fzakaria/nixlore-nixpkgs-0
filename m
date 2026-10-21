From: "kawayww" <kawayww@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tola: 0.8.0 -> 0.8.1
Date: Wed, 21 Oct 2026 11:45:36 +0000
Message-ID: <576712.c6315106773@nixpkgs.nixlore.dev>
In-Reply-To: <576712@nixpkgs.nixlore.dev>
References: <576712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576712#issuecomment-6315106773
X-GitHub-Login: kawayww
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer You're right, “Tests are slow” wasn't accurate. I was thinking of the full upstream CI run when I wrote that comment. I've removed `doCheck = false` and added `--workspace`. The Rust tests take about 2 minutes in the upstream CI.
