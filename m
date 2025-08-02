From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/stalwart: split config into separate file
Date: Sat, 02 Aug 2025 14:31:38 +0000
Message-ID: <427050.c3146540176@nixpkgs.nixlore.dev>
In-Reply-To: <427050@nixpkgs.nixlore.dev>
References: <427050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427050#issuecomment-3146540176
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (example: https://ngi.nixos.org/project/Inventaire/#examples)

The given example here has four large comment blocks about how insecure and unsuitable for use it is, and a bunch of attached code that is used for testing and would not be relevant to a secure deployment, while not showing a reader what an actual example production deployment might look like… and in the meantime, for the purpose of reading it as a *test* all those warnings are pure noise. I feel like this demonstrates what a bad idea this is.
