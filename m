From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] steam,steam-unwrapped: add Darwin bootstrap package
Date: Sun, 15 Mar 2026 08:31:26 +0000
Message-ID: <499915.c4062561082@nixpkgs.nixlore.dev>
In-Reply-To: <499915@nixpkgs.nixlore.dev>
References: <499915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499915#issuecomment-4062561082
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is the right approach. Especially the `buildRuntimeEnv` stuff is _extremely_ NixOS specific, and should not exist on Darwin because it means nothing there.
