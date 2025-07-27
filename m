From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-policy-agent: skip test too dependent on go version
Date: Sun, 27 Jul 2025 19:57:23 +0000
Message-ID: <428831.c3124693494@nixpkgs.nixlore.dev>
In-Reply-To: <428831@nixpkgs.nixlore.dev>
References: <428831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428831#issuecomment-3124693494
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mainly solved the build failure this way to prevent it breaking with future go bumps. Keeping this in sync with the different go versions that can be on stable / unstable sounds like an unnecessary burden to me
