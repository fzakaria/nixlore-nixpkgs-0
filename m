From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] entire: add git-remote-entire helper
Date: Mon, 26 Oct 2026 19:07:44 +0000
Message-ID: <577185.c6424934338@nixpkgs.nixlore.dev>
In-Reply-To: <577185@nixpkgs.nixlore.dev>
References: <577185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577185#issuecomment-6424934338
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welcome to nixpkgs! I don’t have a Darwin machine at hand, but this looks like a sandbox networking issue. adding `__darwinAllowLocalNetworking = true;` should fix it
